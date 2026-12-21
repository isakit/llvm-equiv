	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	absw                            # -- Begin function absw
	.p2align	1
	.type	absw,@function
absw:                                   # @absw
	.cfi_startproc
# %bb.0:                                # %start
	bltz	a0, .LBB0_2
# %bb.1:                                # %p
	ret
.LBB0_2:                                # %n
	negw	a0, a0
	ret
.Lfunc_end0:
	.size	absw, .Lfunc_end0-absw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
