	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	extuw                           # -- Begin function extuw
	.p2align	1
	.type	extuw,@function
extuw:                                  # @extuw
	.cfi_startproc
# %bb.0:
	slli	a0, a0, 32
	srli	a0, a0, 32
	ret
.Lfunc_end0:
	.size	extuw, .Lfunc_end0-extuw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
