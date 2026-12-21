	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	add2048                         # -- Begin function add2048
	.p2align	1
	.type	add2048,@function
add2048:                                # @add2048
	.cfi_startproc
# %bb.0:
	addi	a0, a0, 2047
	addi	a0, a0, 1
	ret
.Lfunc_end0:
	.size	add2048, .Lfunc_end0-add2048
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
