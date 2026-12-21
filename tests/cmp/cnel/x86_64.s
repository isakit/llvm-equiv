	.text
	.file	"func.ll"
	.globl	cnel                            # -- Begin function cnel
	.p2align	4, 0x90
	.type	cnel,@function
cnel:                                   # @cnel
	.cfi_startproc
# %bb.0:
	xorl	%eax, %eax
	cmpq	%rsi, %rdi
	setne	%al
	retq
.Lfunc_end0:
	.size	cnel, .Lfunc_end0-cnel
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
