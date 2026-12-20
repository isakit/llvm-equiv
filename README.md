# QBE Translation Validation

This demo uses ISAKit-derived SMT semantics to prove cross-ISA equivalence
between three architectures that the QBE compiler can generate code for
(x86-64, AArch64, RISC-V)

See `tests/` for the example functions that the `tv.py` tool works on.

## Results

| Test | Functions | Equivalent | Time |
|---|---|---|---|
| `arith.ssa` | 8 | 8 | 72 s |
| `branch.ssa` | 5 | 5 | 93 s |
| `cmp.ssa` | 8 | 8 | 200 s |
| `ext.ssa` | 8 | 8 | 70 s |
| `imm.ssa` | 10 | 10 | 87 s |
