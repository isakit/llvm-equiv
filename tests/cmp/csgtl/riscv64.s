	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	csgtl                           # -- Begin function csgtl
	.p2align	1
	.type	csgtl,@function
csgtl:                                  # @csgtl
	.cfi_startproc
# %bb.0:
	slt	a0, a1, a0
	ret
.Lfunc_end0:
	.size	csgtl, .Lfunc_end0-csgtl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
