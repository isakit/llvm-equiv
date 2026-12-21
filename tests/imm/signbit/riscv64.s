	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	signbit                         # -- Begin function signbit
	.p2align	1
	.type	signbit,@function
signbit:                                # @signbit
	.cfi_startproc
# %bb.0:
	lui	a0, 524288
	ret
.Lfunc_end0:
	.size	signbit, .Lfunc_end0-signbit
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
