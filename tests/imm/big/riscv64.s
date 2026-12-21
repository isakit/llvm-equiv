	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0"
	.file	"func.ll"
	.section	.srodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          # -- Begin function big
.LCPI0_0:
	.quad	81985529216486895               # 0x123456789abcdef
	.text
	.globl	big
	.p2align	1
	.type	big,@function
big:                                    # @big
	.cfi_startproc
# %bb.0:
	lui	a0, %hi(.LCPI0_0)
	ld	a0, %lo(.LCPI0_0)(a0)
	ret
.Lfunc_end0:
	.size	big, .Lfunc_end0-big
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
