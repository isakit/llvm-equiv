	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	addbyte                         # -- Begin function addbyte
	.p2align	1
	.type	addbyte,@function
addbyte:                                # @addbyte
	.cfi_startproc
# %bb.0:
	addw	a0, a0, a1
	ret
.Lfunc_end0:
	.size	addbyte, .Lfunc_end0-addbyte
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
