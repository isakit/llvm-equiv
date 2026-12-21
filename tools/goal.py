"""Writes the goal of a test to standard output.

Usage: tools/goal.py DIR

DIR holds func.ll, the LLVM IR of one function, the linked programs
x86_64.elf, aarch64.elf, and riscv64.elf, and the relations x86_64.smt2,
aarch64.smt2, and riscv64.smt2 that isakit emits for them with the prefixes
x86_64., aarch64., and riscv64. The goal binds the arguments of the function
and the data of the program in the initial state of each target and asserts
that some target does not return or that the results differ, so z3 answers
unsat when the targets agree. docs/ai/Design.md describes the goal.
"""

import re
import struct
import sys
from pathlib import Path

# The stack pointer at entry and the return address, which lies outside every
# program.
STACK = 0x7FF000
RETURN = 0x40000

WIDTHS = {"i8": 8, "i16": 16, "i32": 32, "i64": 64}
EXTENSIONS = {"signext", "zeroext"}


def bv(value, width):
    return "#x" + format(value % (1 << width), f"0{width // 4}x")


def index(n):
    return "#b" + format(n, "05b")


def low(term, width):
    return term if width == 64 else f"((_ extract {width - 1} 0) {term})"


def extend(term, width, signed, to):
    if width == to:
        return term
    op = "sign_extend" if signed else "zero_extend"
    return f"((_ {op} {to - width}) {term})"


class Elf:
    """The symbols and the allocated sections of a little-endian ELF64
    file."""

    def __init__(self, data):
        shoff, = struct.unpack_from("<Q", data, 0x28)
        shentsize, shnum, shstrndx = struct.unpack_from("<HHH", data, 0x3A)
        headers = [
            struct.unpack_from("<IIQQQQIIQQ", data, shoff + i * shentsize)
            for i in range(shnum)]

        def string(table, offset):
            start = headers[table][4] + offset
            return data[start:data.index(b"\0", start)].decode()

        self.sections = []
        self.symbols = {}
        for h in headers:
            name, type, flags, addr, offset, size, link = h[:7]
            self.sections.append((string(shstrndx, name), type, flags, addr,
                                  data[offset:offset + size]))
            # The symbol table.
            if type == 2:
                for k in range(0, size, 24):
                    sname, _, _, _, value, _ = struct.unpack_from(
                        "<IBBHQQ", data, offset + k)
                    self.symbols[string(link, sname)] = value

    def data(self):
        """Returns the address and the bytes of each data section, which
        excludes the code and the unwind tables."""
        PROGBITS, WRITE, ALLOC, EXEC = 1, 0x1, 0x2, 0x4
        sections = [(name, flags, addr, content)
                    for name, type, flags, addr, content in self.sections
                    if type == PROGBITS and flags & ALLOC and not flags & EXEC
                    and not name.startswith(".eh_frame") and content]
        for name, flags, _, _ in sections:
            if flags & WRITE:
                sys.exit(f"error: the writable section {name} is not "
                         "supported")
        return [(addr, content) for _, _, addr, content in sections]


class Target:
    """The registers and the entry state of an architecture."""

    name = ""
    pc = "PC"
    # The width to which an argument or result with an extension attribute is
    # extended in its register.
    ext = 32

    def __init__(self, relation, elf, function):
        self.p = self.name + "."
        self.declared = set(re.findall(
            r"^\((?:declare-const|declare-fun|define-fun) (\S+)", relation,
            re.M))
        steps = re.search(r"^; isakit model of .* over (\d+) steps?$",
                          relation, re.M)
        self.steps = int(steps.group(1))
        self.base = elf.symbols[function]
        self.data = elf.data()
        self.free = []

    def has(self, symbol):
        return self.p + symbol in self.declared

    def entry(self):
        return []


class X86(Target):
    name = "x86_64"
    pc = "RIP"
    args = [7, 6, 2, 1, 8, 9]
    result = 0
    names = {0: "rax", 1: "rcx", 2: "rdx", 4: "rsp", 6: "rsi", 7: "rdi",
             8: "r8", 9: "r9"}

    def reg(self, state, n):
        return f"(select {self.p}s{state}.GPR {index(n)})"

    def entry(self):
        sp = STACK - 8
        ret = "\n    ".join(
            f"(select {self.p}e0 {bv(sp + i, 64)})" for i in reversed(range(8)))
        facts = [("The stack pointer rsp points to the return address.",
                  f"(= {self.reg(0, 4)} {bv(sp, 64)})"),
                 ("", f"(= (concat\n    {ret})\n  {bv(RETURN, 64)})")]
        if self.has("s0.RFLAGS"):
            facts.append(("The trap and alignment check flags are clear.",
                          f"(= ((_ extract 8 8) {self.p}s0.RFLAGS) #b0)"))
            facts.append(("", f"(= ((_ extract 18 18) {self.p}s0.RFLAGS) #b0)"))
        for flag in ["Repeat_String_Operation", "MSRLIST__In_Process"]:
            if self.has(f"s0.{flag}"):
                facts.append(("", f"(= {self.p}s0.{flag} #b0)"))
        return facts


class AArch64(Target):
    name = "aarch64"
    args = list(range(8))
    result = 0
    names = {n: f"x{n}" for n in range(31)}

    def reg(self, state, n):
        return f"(select {self.p}s{state}.R {index(n)})"

    def entry(self):
        facts = [("The return address is in x30.",
                  f"(= {self.reg(0, 30)} {bv(RETURN, 64)})")]
        if self.has("s0.SP_EL0"):
            facts.append(("The stack pointer is SP_EL0.",
                          f"(= {self.p}s0.SP_EL0 {bv(STACK, 64)})"))
        return facts


class RV64(Target):
    name = "riscv64"
    ext = 64
    args = list(range(10, 18))
    result = 10
    names = {1: "ra", 2: "sp", **{10 + k: f"a{k}" for k in range(8)}}

    def reg(self, state, n):
        # A register that no instruction reads or writes keeps a free value.
        for s in (state, 0):
            if self.has(f"s{s}.x{n}"):
                return f"{self.p}s{s}.x{n}"
        free = f"{self.p}free.x{n}"
        if free not in self.free:
            self.free.append(free)
        return free

    def entry(self):
        return [("The stack pointer is sp.",
                 f"(= {self.reg(0, 2)} {bv(STACK, 64)})"),
                ("The return address is in ra.",
                 f"(= {self.reg(0, 1)} {bv(RETURN, 64)})")]


TARGETS = [X86, AArch64, RV64]

DEFINE = re.compile(r"^define\s+([^@]*)@([\w.]+)\s*\(([^)]*)\)", re.M)


def typed(tokens, what):
    """Returns the type and the extension attribute among the tokens of a
    parameter or a return type."""
    types = [t for t in tokens if t in WIDTHS or t == "void"]
    if len(types) != 1:
        sys.exit(f"error: the type of {what} is not supported")
    exts = [t for t in tokens if t in EXTENSIONS]
    return types[0], exts[0] if exts else None


def parse(text):
    """Returns the return type and attribute, name, parameters, and
    preconditions of the one function of an IR file."""
    functions = DEFINE.findall(text)
    if len(functions) != 1:
        sys.exit("error: func.ll must define one function")
    prefix, name, params = functions[0]
    ret = typed(prefix.split(), "the result")
    plist = []
    for p in filter(None, (s.strip() for s in params.split(","))):
        tokens = p.split()
        if not tokens[-1].startswith("%") or tokens[-1][1:].isdigit():
            sys.exit(f"error: the parameter {p} has no name")
        type, ext = typed(tokens, tokens[-1])
        plist.append((tokens[-1][1:], type, ext))
    requires = re.findall(r"^;\s*requires:\s*(.*)$", text, re.M)
    if len(plist) > len(X86.args):
        sys.exit("error: more than six parameters are not supported")
    return ret, name, plist, requires


def data_facts(t):
    facts = []
    for addr, content in t.data:
        facts.append((f"The {len(content)} bytes of data at {bv(addr, 64)}.",
                      "(and\n  " + "\n  ".join(
                          f"(= (select {t.p}e0 {bv(addr + i, 64)}) {bv(b, 8)})"
                          for i, b in enumerate(content)) + ")"))
    return facts


def main():
    test = Path(sys.argv[1])
    (ret, ret_ext), name, params, requires = parse(
        (test / "func.ll").read_text())
    targets = [cls((test / f"{cls.name}.smt2").read_text(),
                   Elf((test / f"{cls.name}.elf").read_bytes()), name)
               for cls in TARGETS]

    def show(type, ext):
        return f"{type} {ext}" if ext else type

    sig = ", ".join(f"{show(t, e)} %{n}" for n, t, e in params)
    out = [f"; The goal of {show(ret, ret_ext)} @{name}({sig}).",
           ";",
           f"; Each target starts at {name} with the return address "
           f"{bv(RETURN, 64)}.",
           "; The goal is unsat when every target returns and the results "
           "agree.",
           ""]
    out.append("; The parameters.")
    for n, t, _ in params:
        out.append(f"(declare-const {n} (_ BitVec {WIDTHS[t]}))")
    facts = {}
    for t in targets:
        lines = facts[t.name] = []
        lines.append((f"{name} is linked at {bv(t.base, 64)}.",
                      f"(= {t.p}program.base {bv(t.base, 64)})"))
        lines.append(("", f"(= {t.p}s0.{t.pc} {t.p}program.base)"))
        lines += t.entry()
        lines += data_facts(t)
        for k, (n, type, ext) in enumerate(params):
            reg = t.reg(0, t.args[k])
            where = f"The parameter %{n} is in {t.names[t.args[k]]}"
            width = WIDTHS[type]
            if ext and width < t.ext:
                kind = ext[:-3]
                lines.append((f"{where}, {kind} extended to {t.ext} bits.",
                              f"(= {low(reg, t.ext)} "
                              f"{extend(n, width, ext == 'signext', t.ext)})"))
            else:
                lines.append((f"{where}.", f"(= {low(reg, width)} {n})"))
    for t in targets:
        for free in t.free:
            out.append(f"(declare-const {free} (_ BitVec 64))")
    for t in targets:
        out.append("")
        out.append(f"; The entry state of {t.name}.")
        for comment, fact in facts[t.name]:
            if comment:
                out.append(f"; {comment}")
            out.append(f"(assert {fact})")
    if requires:
        out.append("")
        out.append("; The preconditions of the function.")
        for r in requires:
            out.append(f"(assert {r})")

    goal = []
    for t in targets:
        n = t.steps
        goal.append(f"(= {t.p}outcome{n} {t.p}Outcome.Undecoded)")
        goal.append(f"(= {t.p}s{n}.{t.pc} {bv(RETURN, 64)})")
    results = [] if ret == "void" else [
        (t, t.reg(t.steps, t.result)) for t in targets]
    if results:
        width = WIDTHS[ret]
        first = low(results[0][1], width)
        for t, r in results[1:]:
            goal.append(f"(= {first} {low(r, width)})")
        for t, r in results:
            if ret_ext and width < t.ext:
                signed = ret_ext == "signext"
                goal.append(f"(= {low(r, t.ext)} "
                            f"{extend(low(r, width), width, signed, t.ext)})")
    out.append("")
    out.append("; Every target returns to the return address after its steps, "
               "which is outside")
    out.append("; the program and so has the outcome Undecoded, and the "
               "results agree in the bits")
    out.append("; of the return type. A result with an extension attribute is "
               "extended as the")
    out.append("; target extends it.")
    out.append("(assert (not (and")
    for g in goal:
        out.append(f"  {g}")
    out.append(")))")
    out.append("(check-sat)")
    values = [n for n, _, _ in params]
    for t in targets:
        values += [f"{t.p}outcome{t.steps}", f"{t.p}s{t.steps}.{t.pc}"]
    values += [r for _, r in results]
    out.append(f"(get-value ({' '.join(values)}))")
    print("\n".join(out))


if __name__ == "__main__":
    main()
