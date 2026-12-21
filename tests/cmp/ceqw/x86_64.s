	.text
	.file	"func.ll"
	.globl	ceqw                            # -- Begin function ceqw
	.p2align	4, 0x90
	.type	ceqw,@function
ceqw:                                   # @ceqw
	.cfi_startproc
# %bb.0:
	xorl	%eax, %eax
	cmpl	%esi, %edi
	sete	%al
	retq
.Lfunc_end0:
	.size	ceqw, .Lfunc_end0-ceqw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
