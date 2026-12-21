	.text
	.file	"func.ll"
	.globl	sarw                            # -- Begin function sarw
	.p2align	4, 0x90
	.type	sarw,@function
sarw:                                   # @sarw
	.cfi_startproc
# %bb.0:
	movl	%esi, %ecx
	movl	%edi, %eax
                                        # kill: def $cl killed $cl killed $ecx
	sarl	%cl, %eax
	retq
.Lfunc_end0:
	.size	sarw, .Lfunc_end0-sarw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
