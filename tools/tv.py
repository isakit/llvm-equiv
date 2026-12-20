"""Checks that QBE compiles the exported functions of IL files to equivalent
machine code for x86-64, AArch64, and RV64.

Usage: tools/tv.py [-o DIR] [--timeout SECONDS] [--function NAME] FILE.ssa...

For each file, the QBE output and the object of each target are written to
DIR/<file>/<target>.s and DIR/<file>/<target>.o. For each exported function,
the SMT relation of each target is written to DIR/<file>/<function>.<target>
.smt2 and the query to DIR/<file>/<function>.query.smt2. docs/ai/Design.md
describes the query.

Environment:
  QBE     QBE compiler, external/qbe/qbe by default, which tools/fetch-qbe.sh
          builds
  ISAKIT  isakit driver, ../isakit/build/isakit/bin/isakit by default
  CLANG   assembler driver, clang by default
  Z3      solver, z3 by default
"""

import argparse
import os
import re
import subprocess
import sys
from dataclasses import dataclass, field
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# The load address of each program, the stack pointer at entry, and the
# return address, which lies outside every program.
BASE = 0x10000
STACK = 0x7FF000
RETURN = 0x40000

WIDTHS = {"w": 32, "l": 64, "sb": 8, "ub": 8, "sh": 16, "uh": 16}


def bv(value, width):
    return f"(_ bv{value % (1 << width)} {width})"


def index(value, width=5):
    return "#b" + format(value, f"0{width}b")


@dataclass
class Param:
    name: str
    type: str


@dataclass
class Function:
    name: str
    ret: str
    params: list
    requires: list = field(default_factory=list)


class Target:
    """How the query reads and writes the registers of an architecture."""

    arch = qbe = triple = config = ""
    asflags = []
    pc = "PC"
    # Whether a 32-bit or narrower value is extended to 64 bits in a
    # register, as the RV64 psABI requires.
    extends = False

    def __init__(self, prefix, declared):
        self.p = prefix
        self.declared = declared
        self.free = []

    def name(self, symbol):
        return self.p + symbol

    def has(self, symbol):
        return self.p + symbol in self.declared

    def reg(self, state, n):
        raise NotImplementedError

    def setup(self):
        return []


class X86(Target):
    arch, qbe, triple = "x86_64", "amd64_sysv", "x86_64-linux-gnu"
    pc = "RIP"
    args = [7, 6, 2, 1, 8, 9]

    def gpr(self, state, n):
        return f"(select {self.p}s{state}.GPR {index(n)})"

    def reg(self, state, n):
        return self.gpr(state, n)

    def arg(self, k):
        return self.args[k]

    def result(self):
        return 0

    def setup(self):
        sp = STACK - 8
        mem = self.name("e0")
        ret = " ".join(
            f"(select {mem} {bv(sp + i, 64)})" for i in reversed(range(8)))
        facts = [f"(= {self.gpr(0, 4)} {bv(sp, 64)})",
                 f"(= (concat {ret}) {bv(RETURN, 64)})"]
        if self.has("s0.RFLAGS"):
            facts.append(f"(= ((_ extract 8 8) {self.p}s0.RFLAGS) #b0)")
            facts.append(f"(= ((_ extract 18 18) {self.p}s0.RFLAGS) #b0)")
        for flag in ["Repeat_String_Operation", "MSRLIST__In_Process"]:
            if self.has(f"s0.{flag}"):
                facts.append(f"(= {self.p}s0.{flag} #b0)")
        return facts


class AArch64(Target):
    arch, qbe, triple = "aarch64", "arm64", "aarch64-linux-gnu"
    config = "aarch64.yaml"

    def reg(self, state, n):
        return f"(select {self.p}s{state}.R {index(n)})"

    def arg(self, k):
        return k

    def result(self):
        return 0

    def setup(self):
        return [f"(= {self.p}s0.SP_EL0 {bv(STACK, 64)})",
                f"(= {self.reg(0, 30)} {bv(RETURN, 64)})"]


class RV64(Target):
    arch, qbe, triple = "riscv64", "rv64", "riscv64-linux-gnu"
    asflags = ["-mno-relax"]
    extends = True

    def reg(self, state, n):
        # A register that no root reads or writes keeps a free value.
        if self.has(f"s{state}.x{n}"):
            return f"{self.p}s{state}.x{n}"
        if self.has(f"s0.x{n}"):
            return f"{self.p}s0.x{n}"
        free = f"{self.p}free.x{n}"
        if free not in self.free:
            self.free.append(free)
        return free

    def arg(self, k):
        return 10 + k

    def result(self):
        return 10

    def setup(self):
        return [f"(= {self.reg(0, 2)} {bv(STACK, 64)})",
                f"(= {self.reg(0, 1)} {bv(RETURN, 64)})"]


TARGETS = [X86, AArch64, RV64]

FUNCTION = re.compile(
    r"^\s*export\s+function\s+(?:(\S+)\s+)?\$([\w.]+)\s*\(([^)]*)\)", re.M)
REQUIRES = re.compile(r"^#\s*requires:\s*(.*)$")


def parse(text):
    """Returns the exported functions of an IL file with the preconditions in
    the comments before each."""
    functions = []
    lines = text.splitlines()
    for m in FUNCTION.finditer(text):
        ret, name, params = m.group(1) or "", m.group(2), m.group(3)
        line = text.count("\n", 0, m.start())
        requires = []
        k = line - 1
        while k >= 0 and lines[k].startswith("#"):
            r = REQUIRES.match(lines[k])
            if r:
                requires.insert(0, r.group(1))
            k -= 1
        plist = []
        for p in filter(None, (s.strip() for s in params.split(","))):
            type, _, pname = p.partition(" ")
            plist.append(Param(pname.strip().lstrip("%"), type))
        functions.append(Function(name, ret, plist, requires))
    return functions


def unsupported(f):
    if f.ret and f.ret not in WIDTHS:
        return f"return type {f.ret}"
    if len(f.params) > len(X86.args):
        return "more than six parameters"
    for p in f.params:
        if p.type not in WIDTHS:
            return f"parameter type {p.type}"
    return None


DECLARATION = re.compile(
    r"^\((?:declare-const|declare-fun|define-fun|declare-sort) (\S+)", re.M)
TOKEN = re.compile(r"[^\s()|;\"]+")


def rename(text, prefix):
    """Prefixes the symbols that a relation declares and drops its logic, so
    that the relations of several targets share one solver context."""
    declared = set(DECLARATION.findall(text))
    out = []
    for line in text.splitlines():
        if line.startswith(";") or line.startswith("(set-logic"):
            continue
        out.append(TOKEN.sub(
            lambda m: prefix + m.group(0) if m.group(0) in declared
            else m.group(0), line))
    return "\n".join(out) + "\n", {prefix + d for d in declared}


def low(term, width):
    return term if width == 64 else f"((_ extract {width - 1} 0) {term})"


def extend(term, width, signed):
    if width == 64:
        return term
    op = "sign_extend" if signed else "zero_extend"
    return f"((_ {op} {64 - width}) {term})"


def query(f, relations, steps):
    """Returns the query of a function, whose goal is unsat when every target
    returns and the results agree."""
    lines = []
    targets = []
    for cls, (text, declared) in relations:
        t = cls(cls.arch + ".", declared)
        lines.append(text)
        targets.append(t)
    for p in f.params:
        lines.append(f"(declare-const {p.name} (_ BitVec {WIDTHS[p.type]}))")
    facts = []
    returned = []
    results = []
    for t in targets:
        n = steps[t.arch]
        facts.append(f"(= {t.name('program.base')} {bv(BASE, 64)})")
        facts.append(f"(= {t.name('s0.' + t.pc)} {t.name('program.base')})")
        facts += t.setup()
        for k, p in enumerate(f.params):
            width = WIDTHS[p.type]
            reg = t.reg(0, t.arg(k))
            if t.extends:
                signed = p.type in ("w", "sb", "sh")
                facts.append(f"(= {reg} {extend(p.name, width, signed)})")
            else:
                facts.append(f"(= {low(reg, width)} {p.name})")
        returned.append(
            f"(= {t.name(f'outcome{n}')} {t.name('Outcome.Undecoded')})")
        returned.append(f"(= {t.name(f's{n}.{t.pc}')} {bv(RETURN, 64)})")
        if f.ret:
            results.append((t, t.reg(n, t.result())))
    for t in targets:
        for free in t.free:
            lines.insert(len(targets), f"(declare-const {free} (_ BitVec 64))")
    facts += f.requires
    agree = []
    if f.ret:
        width = WIDTHS[f.ret]
        first = low(results[0][1], width)
        for t, r in results[1:]:
            agree.append(f"(= {first} {low(r, width)})")
        for t, r in results:
            if t.extends and f.ret == "w":
                agree.append(f"(= {r} {extend(low(r, 32), 32, True)})")
    for fact in facts:
        lines.append(f"(assert {fact})")
    goal = " ".join(returned + agree)
    lines.append(f"(assert (not (and {goal})))")
    lines.append("(check-sat)")
    values = [p.name for p in f.params]
    for t in targets:
        n = steps[t.arch]
        values.append(t.name(f"outcome{n}"))
        values.append(t.name(f"s{n}.{t.pc}"))
    values += [r for _, r in results]
    lines.append(f"(get-value ({' '.join(values)}))")
    return "\n".join(lines) + "\n"


def tool(var, default):
    return os.environ.get(var, str(default))


def run(cmd, **kwargs):
    return subprocess.run(cmd, check=True, text=True, **kwargs)


class Checker:
    def __init__(self, args):
        self.out = args.out
        self.timeout = args.timeout
        self.only = args.function
        self.qbe = tool("QBE", ROOT / "external" / "qbe" / "qbe")
        self.isakit = tool("ISAKIT", ROOT.parent / "isakit" / "build" /
                           "isakit" / "bin" / "isakit")
        self.clang = tool("CLANG", "clang")
        self.z3 = tool("Z3", "z3")
        if not Path(self.qbe).exists():
            sys.exit(f"error: {self.qbe} does not exist, run "
                     "tools/fetch-qbe.sh")
        self.sysroot = Path(run([self.isakit, "--print-sysroot"],
                                capture_output=True).stdout.strip())

    def config(self, cls):
        if cls.config:
            return ROOT / "configs" / cls.config
        return self.sysroot / cls.arch / "configs" / "user.yaml"

    def isakit_args(self, cls, obj, symbols):
        return [self.isakit, f"--target={cls.arch}",
                f"--config={self.config(cls)}", f"--program={obj}",
                *(f"--symbol={s}" for s in symbols)]

    def compile(self, path, work, symbols):
        """Compiles a file for each target and returns whether isakit decodes
        every instruction of its functions."""
        ok = True
        for cls in TARGETS:
            asm, obj = work / f"{cls.arch}.s", work / f"{cls.arch}.o"
            run([self.qbe, "-t", cls.qbe, "-o", str(asm), str(path)])
            run([self.clang, f"--target={cls.triple}", *cls.asflags, "-c",
                 str(asm), "-o", str(obj)])
            result = run(self.isakit_args(cls, obj, symbols) + ["--list"],
                         capture_output=True)
            if result.stderr.strip():
                print(f"{path.name}: {cls.arch}: undecoded instructions",
                      file=sys.stderr)
                print(result.stderr.strip(), file=sys.stderr)
                ok = False
        return ok

    def steps(self, obj, symbol):
        """Returns one more than the number of instructions of a function,
        which bounds its paths when it has no loops."""
        out = run(["llvm-objdump", "-d", f"--disassemble-symbols={symbol}",
                   "--no-show-raw-insn", str(obj)], capture_output=True).stdout
        count = sum(1 for line in out.splitlines()
                    if re.match(r"^\s+[0-9a-f]+:\s", line))
        return count + 1

    def check_function(self, path, work, f):
        reason = unsupported(f)
        if reason:
            print(f"{path.name}: {f.name}: skipped, {reason}")
            return True
        relations, steps = [], {}
        for cls in TARGETS:
            obj = work / f"{cls.arch}.o"
            steps[cls.arch] = self.steps(obj, f.name)
            smt = work / f"{f.name}.{cls.arch}.smt2"
            run(self.isakit_args(cls, obj, [f.name]) +
                ["--emit=smt", f"--steps={steps[cls.arch]}", "--flat-memory",
                 "-o", str(smt)], capture_output=True)
            relations.append((cls, rename(smt.read_text(), cls.arch + ".")))
        q = work / f"{f.name}.query.smt2"
        q.write_text(query(f, relations, steps))
        try:
            result = run([self.z3, f"-T:{self.timeout}", str(q)],
                         capture_output=True)
            answer = result.stdout
        except subprocess.CalledProcessError as e:
            answer = e.stdout or e.stderr
        verdict = answer.split("\n", 1)[0].strip()
        if verdict == "unsat":
            print(f"{path.name}: {f.name}: equivalent")
            return True
        if verdict == "sat":
            print(f"{path.name}: {f.name}: counterexample")
            print(answer.split("\n", 1)[1].strip())
        else:
            print(f"{path.name}: {f.name}: {verdict or 'no answer'}")
        return False

    def check_file(self, path):
        functions = parse(path.read_text())
        if self.only:
            functions = [f for f in functions if f.name in self.only]
        if not functions:
            print(f"{path}: no exported functions", file=sys.stderr)
            return False
        work = self.out / path.stem
        work.mkdir(parents=True, exist_ok=True)
        if not self.compile(path, work, [f.name for f in functions]):
            return False
        ok = True
        for f in functions:
            ok &= self.check_function(path, work, f)
        return ok


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("files", nargs="+", type=Path)
    parser.add_argument("-o", dest="out", type=Path, default=ROOT / "out")
    parser.add_argument("--timeout", type=int, default=300)
    parser.add_argument("--function", action="append")
    args = parser.parse_args()
    checker = Checker(args)
    ok = True
    for path in args.files:
        try:
            ok &= checker.check_file(path)
        except subprocess.CalledProcessError as e:
            print(f"{path}: {' '.join(map(str, e.cmd))} failed",
                  file=sys.stderr)
            if e.stderr:
                print(e.stderr.strip(), file=sys.stderr)
            ok = False
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
