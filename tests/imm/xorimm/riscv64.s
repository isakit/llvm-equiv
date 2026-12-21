	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	xorimm                          # -- Begin function xorimm
	.p2align	1
	.type	xorimm,@function
xorimm:                                 # @xorimm
	.cfi_startproc
# %bb.0:
	lui	a1, 5
	addiw	a1, a1, 1365
	xor	a0, a0, a1
	ret
.Lfunc_end0:
	.size	xorimm, .Lfunc_end0-xorimm
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
