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
    | isakit --target=<arch> --program --symbol (one per exported function)
    v
SMT relation of each function on each target
    | the query of the function
    v
z3: unsat, or a counterexample
```

`tools/tv.py` runs the first three stages and checks that isakit selects a
root for every instruction word of every exported function. It writes the
assembly, the objects, and the roots to `out/<file>/`. RV64 objects are
assembled without linker relaxation, so that the branches within a function
have no relocations.

The configurations are the base configurations of each architecture in the
isakit sysroot: `x86_64/configs/user.yaml`, `aarch64/configs/el0.yaml`, and
`riscv64/configs/user.yaml`. They select no encodings, so the roots are
exactly the instruction words of the program.

## The query

For a function `f` with parameters `p1 ... pn`, the query declares one
bitvector per parameter, named after the parameter without its `%`, of the
width of its IL type (32 bits for `w` and the sub-word types, 64 bits for
`l`). For each target it binds the argument registers of the initial state to
the parameters, runs the relation from the entry of `f` until its return, and
reads the result from the return register.

| Target | Arguments | Result |
|---|---|---|
| amd64_sysv | `rdi`, `rsi`, `rdx`, `rcx`, `r8`, `r9` | `rax` |
| arm64 | `x0` to `x7` | `x0` |
| rv64 | `a0` to `a7` | `a0` |

The bits of an argument register above the width of its parameter follow the
C ABI of the target. The x86-64 and AArch64 ABIs leave them unspecified, so
they are free constants of the query. The RV64 psABI requires 32-bit values
to be sign extended to 64 bits, and a sub-word value to be extended to 64
bits by its signedness, so on rv64 they are the extension of the parameter.

The goal asserts that the results of two targets differ in the bits of the
return type, the low 32 bits for `w` and all 64 for `l`, or that the rv64
result of a `w` function is not sign extended, which its psABI requires of a
return value. A function with a sub-word return type compares the low bits of
that width. Every outcome other than a return is a failure of the check on
that target.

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

## Requirements on isakit

The query stage needs these features of the SMT backend, which the Lean
backend has or `docs/SMT.md` of isakit plans:

* `--steps N`, which chains the relation over N instructions.
* `--program` and `--symbol` with `--emit=smt`, with the instruction of each
  step fetched from the program by the program counter of the state before
  it, so that a step after a branch takes the instruction at its target. A
  step at an address outside the function leaves the state unchanged, which
  lets N bound the longest path through a function without loops.
* Memory as an SMT array of bytes, as `memoryEnv` gives the Lean model of a
  program. Every function QBE emits saves and restores a frame on the stack,
  and its spills pass values through memory, so the uninterpreted cuts of a
  memory access lose the value of a reload.

## Layout

| Path | Contents |
|---|---|
| `tools/fetch-qbe.sh` | checks out and builds the pinned revision of QBE in `external/qbe` |
| `tools/tv.py` | compiles the test cases and checks their instructions |
| `tests/` | test cases, one QBE IL file per area of the backends |
| `out/` | outputs of `tools/tv.py` |
