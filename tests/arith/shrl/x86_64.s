	.text
	.file	"func.ll"
	.globl	shrl                            # -- Begin function shrl
	.p2align	4, 0x90
	.type	shrl,@function
shrl:                                   # @shrl
	.cfi_startproc
# %bb.0:
	movl	%esi, %ecx
	movq	%rdi, %rax
                                        # kill: def $cl killed $cl killed $ecx
	shrq	%cl, %rax
	retq
.Lfunc_end0:
	.size	shrl, .Lfunc_end0-shrl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
