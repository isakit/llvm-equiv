# QBE Translation Validation

This demo uses ISAKit-derived SMT semantics to prove cross-ISA equivalence
between three architectures that the QBE compiler can generate code for
(x86-64, AArch64, RISC-V)

See `tests/` for the example functions that the `tv.py` tool works on.

## Results

| Test | Functions | Equivalent | Time |
|---|---|---|---|
| `tests/arith` | 8 | 8 | 70 s |
| `tests/branch` | 5 | 5 | 112 s |
| `tests/cmp` | 8 | 8 | 69 s |
| `tests/ext` | 8 | 8 | 68 s |
| `tests/imm` | 10 | 10 | 85 s |
