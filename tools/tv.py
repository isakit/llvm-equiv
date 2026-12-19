"""Compiles QBE IL files for each target and checks that isakit decodes every
instruction of their exported functions.

Usage: tools/tv.py [-o DIR] FILE.ssa...

For each file, the QBE output and the object of each target are written to
DIR/<file>/<target>.s and DIR/<file>/<target>.o, and the roots that isakit
selects for the instructions to DIR/<file>/<target>.roots.

Environment:
  QBE     QBE compiler, external/qbe/qbe by default, which tools/fetch-qbe.sh
          builds
  ISAKIT  isakit driver, ../isakit/build/isakit/bin/isakit by default
  CLANG   assembler driver, clang by default
"""

import argparse
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# Each target is the isakit architecture, the QBE target, the clang triple,
# the assembler flags, and the configuration in the sysroot of the
# architecture.
TARGETS = [
    ("x86_64", "amd64_sysv", "x86_64-linux-gnu", [], "user.yaml"),
    ("aarch64", "arm64", "aarch64-linux-gnu", [], "el0.yaml"),
    ("riscv64", "rv64", "riscv64-linux-gnu", ["-mno-relax"], "user.yaml"),
]

EXPORT = re.compile(r"^\s*export\s+function\b[^$]*\$([\w.]+)\s*\(", re.M)


def tool(var, default):
    return os.environ.get(var, str(default))


def run(cmd, **kwargs):
    return subprocess.run(cmd, check=True, text=True, **kwargs)


def check_file(path, out, qbe, isakit, clang, sysroot):
    symbols = EXPORT.findall(path.read_text())
    if not symbols:
        print(f"{path}: no exported functions", file=sys.stderr)
        return False
    work = out / path.stem
    work.mkdir(parents=True, exist_ok=True)
    ok = True
    for arch, qbe_target, triple, asflags, config in TARGETS:
        asm = work / f"{arch}.s"
        obj = work / f"{arch}.o"
        run([qbe, "-t", qbe_target, "-o", str(asm), str(path)])
        run([clang, f"--target={triple}", *asflags, "-c", str(asm),
             "-o", str(obj)])
        result = run([isakit, f"--target={arch}",
                      f"--config={sysroot / arch / 'configs' / config}",
                      f"--program={obj}",
                      *(f"--symbol={s}" for s in symbols), "--list"],
                     capture_output=True)
        roots = [line.split()[0] for line in result.stdout.splitlines()
                 if line and not line[0].isspace()]
        (work / f"{arch}.roots").write_text(result.stdout)
        warnings = result.stderr.strip()
        status = "ok" if not warnings else "undecoded instructions"
        print(f"{path.name}: {arch}: {len(roots)} roots, {status}")
        if warnings:
            print(warnings, file=sys.stderr)
            ok = False
    return ok


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("files", nargs="+", type=Path)
    parser.add_argument("-o", dest="out", type=Path, default=ROOT / "out")
    args = parser.parse_args()

    qbe = tool("QBE", ROOT / "external" / "qbe" / "qbe")
    isakit = tool("ISAKIT",
                  ROOT.parent / "isakit" / "build" / "isakit" / "bin" /
                  "isakit")
    clang = tool("CLANG", "clang")
    if not Path(qbe).exists():
        sys.exit(f"error: {qbe} does not exist, run tools/fetch-qbe.sh")
    sysroot = Path(run([isakit, "--print-sysroot"],
                       capture_output=True).stdout.strip())

    ok = True
    for path in args.files:
        try:
            ok &= check_file(path, args.out, qbe, isakit, clang, sysroot)
        except subprocess.CalledProcessError as e:
            print(f"{path}: {' '.join(map(str, e.cmd))} failed",
                  file=sys.stderr)
            if e.stderr:
                print(e.stderr.strip(), file=sys.stderr)
            ok = False
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
