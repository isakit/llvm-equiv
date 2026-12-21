	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	bitsl                           # -- Begin function bitsl
	.p2align	1
	.type	bitsl,@function
bitsl:                                  # @bitsl
	.cfi_startproc
# %bb.0:
	and	a1, a1, a0
	or	a1, a1, a2
	xor	a0, a0, a1
	ret
.Lfunc_end0:
	.size	bitsl, .Lfunc_end0-bitsl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
