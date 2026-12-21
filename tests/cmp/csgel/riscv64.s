	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	csgel                           # -- Begin function csgel
	.p2align	1
	.type	csgel,@function
csgel:                                  # @csgel
	.cfi_startproc
# %bb.0:
	slt	a0, a0, a1
	xori	a0, a0, 1
	ret
.Lfunc_end0:
	.size	csgel, .Lfunc_end0-csgel
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
