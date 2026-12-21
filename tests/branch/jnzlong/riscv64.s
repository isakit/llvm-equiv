	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	jnzlong                         # -- Begin function jnzlong
	.p2align	1
	.type	jnzlong,@function
jnzlong:                                # @jnzlong
	.cfi_startproc
# %bb.0:                                # %start
	beqz	a0, .LBB0_2
# %bb.1:                                # %t
	li	a0, 1
.LBB0_2:                                # %f
	ret
.Lfunc_end0:
	.size	jnzlong, .Lfunc_end0-jnzlong
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
