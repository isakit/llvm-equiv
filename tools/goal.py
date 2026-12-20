"""Writes the goal of a test to standard output.

Usage: tools/goal.py DIR

DIR holds func.ssa, the QBE IL of one exported function, and the relations
x86_64.smt2, aarch64.smt2, and riscv64.smt2 that isakit emits for it with the
prefixes x86_64., aarch64., and riscv64. The goal binds the arguments of the
function in the initial state of each target and asserts that some target does
not return or that the results differ, so z3 answers unsat when the targets
agree. docs/ai/Design.md describes the goal.
"""

import re
import sys
from pathlib import Path

# The load address of each program, the stack pointer at entry, and the
# return address, which lies outside every program.
BASE = 0x10000
STACK = 0x7FF000
RETURN = 0x40000

WIDTHS = {"w": 32, "l": 64, "sb": 8, "ub": 8, "sh": 16, "uh": 16}
SIGNED = {"w", "sb", "sh"}


def bv(value, width):
    return "#x" + format(value % (1 << width), f"0{width // 4}x")


def index(n):
    return "#b" + format(n, "05b")


def low(term, width):
    return term if width == 64 else f"((_ extract {width - 1} 0) {term})"


def extend(term, width, signed):
    if width == 64:
        return term
    op = "sign_extend" if signed else "zero_extend"
    return f"((_ {op} {64 - width}) {term})"


class Target:
    """The registers and the entry state of an architecture."""

    name = ""
    pc = "PC"
    # Whether a value narrower than 64 bits is extended in a register, as the
    # RV64 psABI requires.
    extends = False

    def __init__(self, relation):
        self.p = self.name + "."
        self.declared = set(re.findall(
            r"^\((?:declare-const|declare-fun|define-fun) (\S+)", relation,
            re.M))
        steps = re.search(r"^; isakit model of .* over (\d+) steps?$",
                          relation, re.M)
        self.steps = int(steps.group(1))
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
        return [("The stack pointer is SP_EL0.",
                 f"(= {self.p}s0.SP_EL0 {bv(STACK, 64)})"),
                ("The return address is in x30.",
                 f"(= {self.reg(0, 30)} {bv(RETURN, 64)})")]


class RV64(Target):
    name = "riscv64"
    args = list(range(10, 18))
    result = 10
    extends = True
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

FUNCTION = re.compile(
    r"^\s*export\s+function\s+(?:(\S+)\s+)?\$([\w.]+)\s*\(([^)]*)\)", re.M)


def parse(text):
    """Returns the return type, name, parameters, and preconditions of the
    one exported function of an IL file."""
    functions = FUNCTION.findall(text)
    if len(functions) != 1:
        sys.exit("error: func.ssa must export one function")
    ret, name, params = functions[0]
    plist = []
    for p in filter(None, (s.strip() for s in params.split(","))):
        type, _, pname = p.partition(" ")
        plist.append((pname.strip().lstrip("%"), type))
    requires = re.findall(r"^#\s*requires:\s*(.*)$", text, re.M)
    for type in [ret] * bool(ret) + [t for _, t in plist]:
        if type not in WIDTHS:
            sys.exit(f"error: the type {type} is not supported")
    if len(plist) > len(X86.args):
        sys.exit("error: more than six parameters are not supported")
    return ret, name, plist, requires


def main():
    test = Path(sys.argv[1])
    ret, name, params, requires = parse((test / "func.ssa").read_text())
    targets = [cls((test / f"{cls.name}.smt2").read_text())
               for cls in TARGETS]

    sig = ", ".join(f"{t} %{n}" for n, t in params)
    out = [f"; The goal of {ret + ' ' if ret else ''}${name}({sig}).",
           ";",
           f"; Each target starts at {name} loaded at {bv(BASE, 64)}, with "
           f"the return address {bv(RETURN, 64)}.",
           "; The goal is unsat when every target returns and the results "
           "agree.",
           ""]
    out.append("; The parameters.")
    for n, t in params:
        out.append(f"(declare-const {n} (_ BitVec {WIDTHS[t]}))")
    facts = {}
    for t in targets:
        lines = facts[t.name] = []
        lines.append(("", f"(= {t.p}program.base {bv(BASE, 64)})"))
        lines.append(("", f"(= {t.p}s0.{t.pc} {t.p}program.base)"))
        lines += t.entry()
        for k, (n, type) in enumerate(params):
            reg = t.reg(0, t.args[k])
            where = f"The parameter %{n} is in {t.names[t.args[k]]}"
            if t.extends and WIDTHS[type] < 64:
                kind = "sign" if type in SIGNED else "zero"
                lines.append((f"{where}, {kind} extended.",
                              f"(= {reg} {extend(n, WIDTHS[type], type in SIGNED)})"))
            elif t.extends:
                lines.append((f"{where}.", f"(= {reg} {n})"))
            else:
                lines.append((f"{where}.", f"(= {low(reg, WIDTHS[type])} {n})"))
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
    results = [(t, t.reg(t.steps, t.result)) for t in targets] if ret else []
    if ret:
        width = WIDTHS[ret]
        first = low(results[0][1], width)
        for t, r in results[1:]:
            goal.append(f"(= {first} {low(r, width)})")
        for t, r in results:
            if t.extends and ret == "w":
                goal.append(f"(= {r} {extend(low(r, 32), 32, True)})")
    out.append("")
    out.append("; Every target returns to the return address after its steps, "
               "which is outside")
    out.append("; the program and so has the outcome Undecoded, and the "
               "results agree in the bits")
    out.append("; of the return type. A 32-bit result of RV64 is sign "
               "extended.")
    out.append("(assert (not (and")
    for g in goal:
        out.append(f"  {g}")
    out.append(")))")
    out.append("(check-sat)")
    values = [n for n, _ in params]
    for t in targets:
        values += [f"{t.p}outcome{t.steps}", f"{t.p}s{t.steps}.{t.pc}"]
    values += [r for _, r in results]
    out.append(f"(get-value ({' '.join(values)}))")
    print("\n".join(out))


if __name__ == "__main__":
    main()
