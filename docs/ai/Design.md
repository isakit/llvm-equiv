# qbe-tv Design

qbe-tv compiles each exported function of a QBE IL file for amd64_sysv,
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

```
FILE.ssa
    | qbe -t amd64_sysv / arm64 / rv64
    v
<target>.s
    | clang -c (-mno-relax for rv64)
    v
<target>.o
    | isakit --target=<arch> --program --symbol=<function> --emit=smt
    |        --steps=<instructions + 1> --flat-memory
    v
<function>.<target>.smt2
    | prefix the symbols of each target, bind the arguments, state the goal
    v
<function>.query.smt2
    | z3
    v
unsat (equivalent), or a counterexample
```

`tools/tv.py` runs every stage. It first checks that isakit selects a root
for every instruction word of every exported function, and then writes one
query per function. RV64 objects are assembled without linker relaxation, so
that the branches within a function have no relocations.

The configurations are the base configuration `user.yaml` of the isakit
sysroot for x86-64 and RV64, and `configs/aarch64.yaml` for AArch64, which is
`el0.yaml` of the sysroot with MPAM disabled. None of them selects encodings,
so the roots are exactly the instruction words of the program.

Each relation runs one step more than the function has instructions, which
bounds every path through a function without loops, so that the return to
an address outside the function shows as the outcome `Undecoded`. The memory
is a flat array of bytes, so that the reload of a spilled value or a saved
register returns the stored value.

## The query

For a function `f` with parameters `p1 ... pn`, the query declares one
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
they are free in the query. The RV64 psABI requires 32-bit values to be sign
extended to 64 bits, and a sub-word value to be extended by its signedness,
so on rv64 they are the extension of the parameter. On x86-64, the query also
clears the trap and alignment check flags.

The goal asserts that some target does not return to the return address with
the outcome `Undecoded` after its steps, that the results of two targets
differ in the bits of the return type (the low 32 bits for `w`, all 64 for
`l`, and the low 8 or 16 for the sub-word types), or that the rv64 result of a
`w` function is not sign extended, which its psABI requires of a return
value. An unsat goal proves the function equivalent on the three targets. A
sat goal prints the arguments, the outcome and PC of each target after its
steps, and each result.

### Preconditions

A comment of the form

```
# requires: TERM
```

in the lines before an exported function adds an assertion of the SMT-LIB
term `TERM` over the parameters of the function. Preconditions state the
arguments on which the IL leaves the result unspecified, which differ between
targets without a bug: division and remainder by zero, and the signed
division of the most negative value by -1, which raises `#DE` on x86-64 and
gives a result on the other targets.

## isakit features

The check uses the program mode of the isakit SMT backend
(`docs/ai/using/SMT.md` in isakit): `--program` with `--emit=smt` fetches the
instruction of each step at the PC, `--steps` chains the step relation, and
`--flat-memory` makes the environment an array of bytes. The AArch64 step
retires the hints that execute as NOPs, such as the `BTI` that QBE emits at
the entry of each function.

## Layout

| Path | Contents |
|---|---|
| `tools/fetch-qbe.sh` | checks out and builds the pinned revision of QBE in `external/qbe` |
| `tools/tv.py` | compiles the test cases, writes the queries, and runs them |
| `configs/aarch64.yaml` | the AArch64 configuration |
| `tests/` | test cases, one QBE IL file per area of the backends |
| `out/` | outputs of `tools/tv.py` |
