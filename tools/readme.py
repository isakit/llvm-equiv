"""Writes the README of a test to standard output.

Usage: tools/readme.py DIR

DIR holds func.ssa, the objects and relations of each target, goal.smt2, and
result.txt, as the Makefile generates them. The README links to each file and
shows the QBE IL, the instructions of each target, the goal, and the result.
"""

import os
import re
import subprocess
import sys
from pathlib import Path

OBJDUMP = os.environ.get("LLVM_OBJDUMP", "llvm-objdump")
NM = os.environ.get("LLVM_NM", "llvm-nm")

# Each target is the name of its files, its title, and whether its listing
# shows instructions as words rather than as bytes in memory order.
TARGETS = [("x86_64", "x86-64", False), ("aarch64", "AArch64", True),
           ("riscv64", "RV64", True)]

# The encoding is a word, as AArch64 shows it, or bytes in memory order.
LINE = re.compile(
    r"^\s*([0-9a-f]+):\s+([0-9a-f]{8}\s|(?:[0-9a-f]{2} )+)\s*(.*)$")


def run(*cmd):
    return subprocess.run(cmd, check=True, text=True,
                          capture_output=True).stdout


def listing(obj, symbol, words):
    """Returns the offset, the encoding, and the text of each instruction of
    a function, without the padding after it."""
    size = None
    for line in run(NM, "-S", str(obj)).splitlines():
        fields = line.split()
        if len(fields) == 4 and fields[3] == symbol:
            size = int(fields[1], 16)
    out = run(OBJDUMP, "-d", f"--disassemble-symbols={symbol}", str(obj))
    rows = []
    for line in out.splitlines():
        m = LINE.match(line)
        if not m:
            continue
        offset = int(m.group(1), 16)
        if size is not None and offset >= size:
            break
        data = m.group(2).split()
        if len(data) > 1 and words:
            data.reverse()
        code = "".join(data)
        text = re.sub(r"\s+", " ", m.group(3)).strip()
        text = re.sub(r" <[^>]*>$", "", text)
        rows.append((offset, code, text))
    return rows


def format_listing(rows):
    width = max(len(code) for _, code, _ in rows)
    lines = []
    for offset, code, text in rows:
        mnemonic, _, operands = text.partition(" ")
        lines.append(f"0x{offset:02x}  {code:<{width}}  {mnemonic:<7}"
                     f"{operands}".rstrip())
    return "\n".join(lines)


def main():
    test = Path(sys.argv[1])
    name = test.name
    source = (test / "func.ssa").read_text().strip()
    result = (test / "result.txt").read_text().strip()
    verdict = result.split("\n", 1)[0]
    status = {"unsat": "equivalent", "sat": "counterexample"}.get(
        verdict, verdict or "no answer")

    rows = {t: listing(test / f"{t}.o", name, words) for t, _, words in TARGETS}
    steps = {}
    for t, _, _ in TARGETS:
        relation = (test / f"{t}.smt2").read_text()
        m = re.search(r"^; isakit model of .* over (\d+) steps?$", relation,
                      re.M)
        steps[t] = m.group(1) if m else "?"

    out = [f"# {name}", "", "| | |", "|---|---|",
           f"| Function | `{name}` |",
           f"| Category | [{test.parent.name}](..) |",
           f"| Result | {status} ([result.txt](result.txt)) |",
           "| QBE IL | [func.ssa](func.ssa) |",
           "| Goal | [goal.smt2](goal.smt2) |"]
    out.append("")
    out.append("| Target | Instructions | Steps | Assembly | Relation |")
    out.append("|---|---|---|---|---|")
    for t, title, _ in TARGETS:
        kb = (test / f"{t}.smt2").stat().st_size // 1024
        out.append(f"| {title} | {len(rows[t])} | {steps[t]} | "
                   f"[{t}.s]({t}.s) | [{t}.smt2]({t}.smt2) ({kb} KB) |")
    out += ["", "## QBE IL", "", "```", source, "```"]
    for t, title, _ in TARGETS:
        out += ["", f"## {title}", "", "```", format_listing(rows[t]), "```"]
    out += ["", "## Goal", "", "```smt2",
            (test / "goal.smt2").read_text().strip(), "```"]
    out += ["", "## Result", "", "```", result, "```"]
    print("\n".join(out))


if __name__ == "__main__":
    main()
