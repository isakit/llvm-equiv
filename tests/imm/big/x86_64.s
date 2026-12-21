	.text
	.file	"func.ll"
	.globl	big                             # -- Begin function big
	.p2align	4, 0x90
	.type	big,@function
big:                                    # @big
	.cfi_startproc
# %bb.0:
	movabsq	$81985529216486895, %rax        # imm = 0x123456789ABCDEF
	retq
.Lfunc_end0:
	.size	big, .Lfunc_end0-big
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
