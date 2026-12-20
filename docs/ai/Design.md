# qbe-equiv Design

qbe-equiv compiles each exported function of a QBE IL file for amd64_sysv,
arm64, and rv64, and proves with an SMT solver that the three machine code
functions return the same value for every argument the IL allows. The
semantics of the machine code are the SMT relations that isakit generates
from the Intel, Arm, and RISC-V specifications. A counterexample is a set of
arguments on which two targets disagree, which points to a bug in one of the
QBE backends, in the specification, or in isakit.

The check needs no semantics of the IL. QBE leaves few results of its IL
unspecified, so three targets that agree on every argument within the
preconditions of a function compute the function as written, unless all
three backends share the same mistake.

## Pipeline

Each test is a directory `tests/<category>/<function>` that holds `func.ssa`,
the QBE IL of one exported function, and the files that the Makefile
generates from it:

```
func.ssa
    | qbe -t amd64_sysv / arm64 / rv64
    v
x86_64.s, aarch64.s, riscv64.s
    | clang -c (-mno-relax for rv64)
    v
x86_64.o, aarch64.o, riscv64.o
    | isakit --program --symbol=<function> --emit=smt
    |        --steps=<instructions + 1> --flat-memory --smt-prefix=<target>.
    v
x86_64.smt2, aarch64.smt2, riscv64.smt2
    | tools/goal.py
    v
goal.smt2
    | cat x86_64.smt2 aarch64.smt2 riscv64.smt2 goal.smt2 | z3 -in
    v
result.txt: unsat (equivalent), or sat and a counterexample
    | tools/readme.py
    v
README.md: links to the files, the QBE IL, the listings, the goal, and
           the result
```

`make` prints each command, and `make check` builds every `result.txt` and
`README.md` and reports each test. A single stage of a test is a target of
its own, such as `make tests/branch/absw/aarch64.smt2`. Every file of a test
except the objects is committed, so that the READMEs link to the assembly
and the relations. Each relation holds 100 to 200 KB and records the isakit
version that wrote it.

The listings of a README come from `llvm-objdump` of the objects, up to the
size of the function, with AArch64 and RV64 instructions as words and x86-64
instructions as bytes in memory order.

The prefix of each relation keeps the symbols of the three targets apart, so
that the relations and the goal concatenate into one solver context. RV64
objects are assembled without linker relaxation, so that the branches within
a function have no relocations.

The configurations are the base configuration `user.yaml` of the isakit
sysroot for x86-64 and RV64, and `configs/aarch64.yaml` for AArch64, which is
`el0.yaml` of the sysroot with MPAM disabled. None of them selects encodings,
so the roots are exactly the instruction words of the program.

Each relation runs one step more than the function has instructions, which
bounds every path through a function without loops, so that the return to
an address outside the function shows as the outcome `Undecoded`. The memory
is a flat array of bytes, so that the reload of a spilled value or a saved
register returns the stored value.

## The goal

For a function `f` with parameters `p1 ... pn`, `goal.smt2` declares one
bitvector per parameter, named after the parameter without its `%`, of the
width of its IL type: 32 bits for `w`, 64 for `l`, and 8 or 16 for the
sub-word types. Each target starts at the entry of `f` loaded at `0x10000`,
with the stack pointer at `0x7ff000` (`0x7feff8` on x86-64, after the call
pushed the return address) and the return address `0x40000`, in `x30`, `ra`,
or the top of the stack. The goal holds for these addresses only, which keeps
the queries small. A function whose result depends on the addresses of its
code or stack is outside what the check covers.

| Target | Arguments | Result |
|---|---|---|
| amd64_sysv | `rdi`, `rsi`, `rdx`, `rcx`, `r8`, `r9` | `rax` |
| arm64 | `x0` to `x7` | `x0` |
| rv64 | `a0` to `a7` | `a0` |

The bits of an argument register above the width of its parameter follow the
C ABI of the target. The x86-64 and AArch64 ABIs leave them unspecified, so
they are free in the goal. The RV64 psABI requires 32-bit values to be sign
extended to 64 bits, and a sub-word value to be extended by its signedness,
so on rv64 they are the extension of the parameter. On x86-64, the goal also
clears the trap and alignment check flags.

The goal asserts that some target does not return to the return address with
the outcome `Undecoded` after its steps, that the results of two targets
differ in the bits of the return type (the low 32 bits for `w`, all 64 for
`l`, and the low 8 or 16 for the sub-word types), or that the rv64 result of a
`w` function is not sign extended, which its psABI requires of a return
value. An unsat goal proves the function equivalent on the three targets. For
a sat goal, `result.txt` holds the arguments, the outcome and PC of each
target after its steps, and each result.

### Preconditions

A comment of the form

```
# requires: TERM
```

in `func.ssa` adds an assertion of the SMT-LIB term `TERM` over the
parameters of the function to the goal. Preconditions state the
arguments on which the IL leaves the result unspecified, which differ between
targets without a bug: division and remainder by zero, and the signed
division of the most negative value by -1, which raises `#DE` on x86-64 and
gives a result on the other targets.

## isakit features

The check uses the program mode of the isakit SMT backend
(`docs/ai/using/SMT.md` in isakit): `--program` with `--emit=smt` fetches the
instruction of each step at the PC, `--steps` chains the step relation,
`--flat-memory` makes the environment an array of bytes, and `--smt-prefix`
keeps the symbols of the targets apart. The AArch64 step
retires the hints that execute as NOPs, such as the `BTI` that QBE emits at
the entry of each function.

## Layout

| Path | Contents |
|---|---|
| `Makefile` | the stages of each test, and `check` |
| `tools/fetch-qbe.sh` | checks out and builds the pinned revision of QBE in `external/qbe` |
| `tools/goal.py` | writes the goal of a test |
| `tools/readme.py` | writes the README of a test |
| `configs/aarch64.yaml` | the AArch64 configuration |
| `tests/<category>/<function>/` | a test: `func.ssa` and the files generated from it, including its `README.md` |
