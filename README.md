# QBE Translation Validation

This demo uses ISAKit-derived SMT semantics to prove cross-ISA equivalence
between three architectures that the QBE compiler can generate code for
(x86-64, AArch64, RISC-V)

## Examples

- `arith`: [addw](tests/arith/addw/README.md), [bitsl](tests/arith/bitsl/README.md), [mulw](tests/arith/mulw/README.md), [negl](tests/arith/negl/README.md), [sarw](tests/arith/sarw/README.md), [shlw](tests/arith/shlw/README.md), [shrl](tests/arith/shrl/README.md), [subl](tests/arith/subl/README.md)
- `branch`: [absw](tests/branch/absw/README.md), [jnzlong](tests/branch/jnzlong/README.md), [minl](tests/branch/minl/README.md), [signw](tests/branch/signw/README.md), [umaxl](tests/branch/umaxl/README.md)
- `cmp`: [ceqw](tests/cmp/ceqw/README.md), [cnel](tests/cmp/cnel/README.md), [csgel](tests/cmp/csgel/README.md), [csgtl](tests/cmp/csgtl/README.md), [csltw](tests/cmp/csltw/README.md), [cugel](tests/cmp/cugel/README.md), [culew](tests/cmp/culew/README.md), [cultw](tests/cmp/cultw/README.md)
- `ext`: [addbyte](tests/ext/addbyte/README.md), [adduhalf](tests/ext/adduhalf/README.md), [extsb](tests/ext/extsb/README.md), [extsw](tests/ext/extsw/README.md), [extuh](tests/ext/extuh/README.md), [extuw](tests/ext/extuw/README.md), [lowword](tests/ext/lowword/README.md), [widen](tests/ext/widen/README.md)
- `imm`: [add2047](tests/imm/add2047/README.md), [add2048](tests/imm/add2048/README.md), [add4096](tests/imm/add4096/README.md), [andmask](tests/imm/andmask/README.md), [big](tests/imm/big/README.md), [minus1](tests/imm/minus1/README.md), [orhigh](tests/imm/orhigh/README.md), [signbit](tests/imm/signbit/README.md), [subneg2049](tests/imm/subneg2049/README.md), [xorimm](tests/imm/xorimm/README.md)

## Results

| Test | Functions | Equivalent | Time |
|---|---|---|---|
| `tests/arith` | 8 | 8 | 70 s |
| `tests/branch` | 5 | 5 | 112 s |
| `tests/cmp` | 8 | 8 | 69 s |
| `tests/ext` | 8 | 8 | 68 s |
| `tests/imm` | 10 | 10 | 85 s |
