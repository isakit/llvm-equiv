	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	add2047                         # -- Begin function add2047
	.p2align	1
	.type	add2047,@function
add2047:                                # @add2047
	.cfi_startproc
# %bb.0:
	addi	a0, a0, 2047
	ret
.Lfunc_end0:
	.size	add2047, .Lfunc_end0-add2047
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
