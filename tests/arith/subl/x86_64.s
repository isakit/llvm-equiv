	.text
	.file	"func.ll"
	.globl	subl                            # -- Begin function subl
	.p2align	4, 0x90
	.type	subl,@function
subl:                                   # @subl
	.cfi_startproc
# %bb.0:
	movq	%rdi, %rax
	subq	%rsi, %rax
	retq
.Lfunc_end0:
	.size	subl, .Lfunc_end0-subl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
