# llvm-equiv Design

llvm-equiv compiles the LLVM IR of one function with `llc` for x86-64,
AArch64, and RV64, and proves with an SMT solver that the three machine code
functions return the same value for every argument the IR allows. The
semantics of the machine code are the SMT relations that isakit generates
from the Intel, Arm, and RISC-V specifications. A counterexample is a set of
arguments on which two targets disagree, which points to a bug in one of the
LLVM backends, in the specification, or in isakit.

Every target compiles the same IR, and the middle-end pipeline of `opt` does
not run, so the check covers code generation. The IR passes and the
SelectionDAG combines of `llc` that do not depend on the target are common to
the three targets, so a mistake in them may show in all three. The check needs
no semantics of the IR. Three targets that agree on every argument within the
preconditions of a function compute the function as written, unless all three
backends share the same mistake. LLVM IR leaves the result of many operations
undefined as poison, such as a shift by at least the width of its operand or
an overflow of an `add nsw`, and the backends may then disagree without a bug.
The tests avoid these operations, or state the arguments that reach them in a
precondition.

## Pipeline

Each test is a directory `tests/<category>/<function>` that holds `func.ll`,
the LLVM IR of one function, and the files that the Makefile generates from
it:

```
func.ll
    | llc -O2 -mtriple=x86_64 / aarch64 / riscv64 (rv64gc)
    v
x86_64.s, aarch64.s, riscv64.s
    | clang -c (-mno-relax for rv64)
    v
x86_64.o, aarch64.o, riscv64.o
    | ld.lld -static --section-start=.text=0x10000
    v
x86_64.elf, aarch64.elf, riscv64.elf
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
README.md: links to the files, the LLVM IR, the listings, the goal, and
           the result
```

`make` prints each command, and `make check` builds every `result.txt` and
`README.md` and reports each test. A single stage of a test is a target of
its own, such as `make tests/branch/absw/aarch64.smt2`. Every file of a test
except the objects and the linked programs is committed, so that the READMEs
link to the assembly and the relations. Each relation records the isakit
version that wrote it, and each README records the `llc` version.

The Makefile pins the major version of LLVM in `LLVM_VERSION` and stops when
`llc` reports another. The tools default to the names that carry that version,
such as `llc-19`, and each can be overridden with a variable of the Makefile.
A new version of LLVM changes the code of most tests, so updating the version
means regenerating every test and reviewing the differences.

The RV64 code uses the extensions of rv64gc. The x86-64 and AArch64 code uses
the base features of `llc` for those targets.

Each program is linked with its `.text` at `0x10000`, where the function is
the only code. The linker resolves the references of the code to the data
that `llc` places in other sections, such as the constant pools of RV64. RV64
objects are assembled without linker relaxation, so that the linker leaves the
instructions that `llc` emitted. The listings of a README come from
`llvm-objdump` of the linked programs, up to the size of the function, with
AArch64 and RV64 instructions as words or halfwords and x86-64 instructions as
bytes in memory order.

The prefix of each relation keeps the symbols of the three targets apart, so
that the relations and the goal concatenate into one solver context.

The configurations are the base configuration `user.yaml` of the isakit
sysroot for x86-64 and RV64, and `configs/aarch64.yaml` for AArch64, which is
`el0.yaml` of the sysroot with MPAM disabled. None of them selects encodings,
so the roots are exactly the instruction words of the program.

Each relation runs one step more than the function has instructions, which
bounds every path through a function without loops, so that the return to an
address outside the function shows as the outcome `Undecoded`. The
instructions are counted over `.text`, which holds only the function, since
the local symbols of jump table targets end the disassembly of a symbol. The
memory is a flat array of bytes, so that the reload of a spilled value or a
saved register returns the stored value.

## The goal

For a function `f` with parameters `p1 ... pn`, `goal.smt2` declares one
bitvector per parameter, named after the parameter without its `%`, of the
width of its IR type, which is one of `i8`, `i16`, `i32`, and `i64`. Each
target starts at the entry of `f`, whose address in the linked program is
`program.base`, with the stack pointer at `0x7ff000` (`0x7feff8` on x86-64,
after the call pushed the return address) and the return address `0x40000`,
in `x30`, `ra`, or the top of the stack. The goal holds for these addresses
only, which keeps the queries small. A function whose result depends on the
addresses of its code or stack is outside what the check covers.

| Target | Arguments | Result |
|---|---|---|
| x86-64 | `rdi`, `rsi`, `rdx`, `rcx`, `r8`, `r9` | `rax` |
| AArch64 | `x0` to `x7` | `x0` |
| RV64 | `a0` to `a7` | `a0` |

The memory at entry holds the bytes of each allocated, non-executable section
of the program other than the unwind tables, at the addresses where the
program is linked. The rest of the memory is free. `goal.py` stops with an
error for a writable section, since a global variable may hold another value
than its initializer when the function is called, and the goal has no
variable that the memories of the three targets share.

The bits of an argument register above the width of its parameter follow the
extension attribute of the parameter, as `llc` lowers it for the target. A
parameter with `signext` or `zeroext` narrower than the width to which the
target extends arguments is extended to that width, which is 32 bits on
x86-64 and AArch64 and 64 bits on RV64. The other bits are free. The RV64
psABI requires 32-bit values to be sign extended to 64 bits, and the tests
mark every `i32` parameter and result `signext`, as clang does for RV64. On
x86-64, the goal also clears the trap and alignment check flags.

The goal asserts that some target does not return to the return address with
the outcome `Undecoded` after its steps, that the results of two targets
differ in the bits of the return type, or that a result with an extension
attribute is not extended to the width of its target. An unsat goal proves
the function equivalent on the three targets. For a sat goal, `result.txt`
holds the arguments, the outcome and PC of each target after its steps, and
each result.

### Preconditions

A comment of the form

```
; requires: TERM
```

in `func.ll` adds an assertion of the SMT-LIB term `TERM` over the
parameters of the function to the goal. Preconditions state the arguments on
which the IR leaves the result undefined, which differ between targets
without a bug. Division by zero and the signed division of the most negative
value by -1 are among them.

## isakit features

The check uses the program mode of the isakit SMT backend
(`docs/ai/using/SMT.md` in isakit): `--program` with `--emit=smt` fetches the
instruction of each step at the PC, `--steps` chains the step relation,
`--flat-memory` makes the environment an array of bytes, and `--smt-prefix`
keeps the symbols of the targets apart.

## Layout

| Path | Contents |
|---|---|
| `Makefile` | the stages of each test, and `check` |
| `tools/goal.py` | writes the goal of a test |
| `tools/readme.py` | writes the README of a test |
| `configs/aarch64.yaml` | the AArch64 configuration |
| `tests/<category>/<function>/` | a test: `func.ll` and the files generated from it, including its `README.md` |
