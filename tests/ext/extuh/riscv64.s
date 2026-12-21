	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	extuh                           # -- Begin function extuh
	.p2align	1
	.type	extuh,@function
extuh:                                  # @extuh
	.cfi_startproc
# %bb.0:
	slli	a0, a0, 48
	srli	a0, a0, 48
	ret
.Lfunc_end0:
	.size	extuh, .Lfunc_end0-extuh
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
