	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	subneg2049                      # -- Begin function subneg2049
	.p2align	1
	.type	subneg2049,@function
subneg2049:                             # @subneg2049
	.cfi_startproc
# %bb.0:
	addi	a0, a0, -2048
	addi	a0, a0, -1
	ret
.Lfunc_end0:
	.size	subneg2049, .Lfunc_end0-subneg2049
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
