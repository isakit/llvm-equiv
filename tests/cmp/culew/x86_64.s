	.text
	.file	"func.ll"
	.globl	culew                           # -- Begin function culew
	.p2align	4, 0x90
	.type	culew,@function
culew:                                  # @culew
	.cfi_startproc
# %bb.0:
	xorl	%eax, %eax
	cmpl	%esi, %edi
	setbe	%al
	retq
.Lfunc_end0:
	.size	culew, .Lfunc_end0-culew
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
