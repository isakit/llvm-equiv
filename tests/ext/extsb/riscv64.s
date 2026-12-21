	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	extsb                           # -- Begin function extsb
	.p2align	1
	.type	extsb,@function
extsb:                                  # @extsb
	.cfi_startproc
# %bb.0:
	slli	a0, a0, 56
	srai	a0, a0, 56
	ret
.Lfunc_end0:
	.size	extsb, .Lfunc_end0-extsb
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
