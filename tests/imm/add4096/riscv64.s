	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.globl	add4096                         # -- Begin function add4096
	.p2align	1
	.type	add4096,@function
add4096:                                # @add4096
	.cfi_startproc
# %bb.0:
	lui	a1, 1
	addw	a0, a0, a1
	ret
.Lfunc_end0:
	.size	add4096, .Lfunc_end0-add4096
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
