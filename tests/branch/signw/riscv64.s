	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	signw                           # -- Begin function signw
	.p2align	1
	.type	signw,@function
signw:                                  # @signw
	.cfi_startproc
# %bb.0:                                # %start
	blez	a0, .LBB0_3
# %bb.1:                                # %pos
	li	a0, 1
.LBB0_2:                                # %zero
	ret
.LBB0_3:                                # %notpos
	beqz	a0, .LBB0_2
# %bb.4:                                # %negative
	li	a0, -1
	ret
.Lfunc_end0:
	.size	signw, .Lfunc_end0-signw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
