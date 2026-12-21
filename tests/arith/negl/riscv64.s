	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	negl                            # -- Begin function negl
	.p2align	1
	.type	negl,@function
negl:                                   # @negl
	.cfi_startproc
# %bb.0:
	neg	a0, a0
	ret
.Lfunc_end0:
	.size	negl, .Lfunc_end0-negl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
