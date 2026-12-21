	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	andmask                         # -- Begin function andmask
	.p2align	1
	.type	andmask,@function
andmask:                                # @andmask
	.cfi_startproc
# %bb.0:
	li	a1, 255
	slli	a1, a1, 32
	addi	a1, a1, 255
	and	a0, a0, a1
	ret
.Lfunc_end0:
	.size	andmask, .Lfunc_end0-andmask
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
