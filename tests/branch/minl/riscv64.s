	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	minl                            # -- Begin function minl
	.p2align	1
	.type	minl,@function
minl:                                   # @minl
	.cfi_startproc
# %bb.0:                                # %start
	blt	a0, a1, .LBB0_2
# %bb.1:                                # %second
	mv	a0, a1
.LBB0_2:                                # %done
	ret
.Lfunc_end0:
	.size	minl, .Lfunc_end0-minl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
