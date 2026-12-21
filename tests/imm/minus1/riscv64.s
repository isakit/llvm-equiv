	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	minus1                          # -- Begin function minus1
	.p2align	1
	.type	minus1,@function
minus1:                                 # @minus1
	.cfi_startproc
# %bb.0:
	li	a0, -1
	ret
.Lfunc_end0:
	.size	minus1, .Lfunc_end0-minus1
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
