	.text
	.file	"func.ll"
	.globl	negl                            # -- Begin function negl
	.p2align	4, 0x90
	.type	negl,@function
negl:                                   # @negl
	.cfi_startproc
# %bb.0:
	movq	%rdi, %rax
	negq	%rax
	retq
.Lfunc_end0:
	.size	negl, .Lfunc_end0-negl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
