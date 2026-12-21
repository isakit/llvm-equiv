	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	adduhalf                        # -- Begin function adduhalf
	.p2align	1
	.type	adduhalf,@function
adduhalf:                               # @adduhalf
	.cfi_startproc
# %bb.0:
	addw	a0, a0, a1
	ret
.Lfunc_end0:
	.size	adduhalf, .Lfunc_end0-adduhalf
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
