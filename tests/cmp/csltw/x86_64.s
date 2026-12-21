	.text
	.file	"func.ll"
	.globl	csltw                           # -- Begin function csltw
	.p2align	4, 0x90
	.type	csltw,@function
csltw:                                  # @csltw
	.cfi_startproc
# %bb.0:
	xorl	%eax, %eax
	cmpl	%esi, %edi
	setl	%al
	retq
.Lfunc_end0:
	.size	csltw, .Lfunc_end0-csltw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
