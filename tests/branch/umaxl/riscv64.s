	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	umaxl                           # -- Begin function umaxl
	.p2align	1
	.type	umaxl,@function
umaxl:                                  # @umaxl
	.cfi_startproc
# %bb.0:                                # %start
	bgeu	a1, a0, .LBB0_2
# %bb.1:                                # %first
	ret
.LBB0_2:                                # %second
	mv	a0, a1
	ret
.Lfunc_end0:
	.size	umaxl, .Lfunc_end0-umaxl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
