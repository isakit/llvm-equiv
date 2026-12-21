	.text
	.file	"func.ll"
	.globl	cultw                           # -- Begin function cultw
	.p2align	4, 0x90
	.type	cultw,@function
cultw:                                  # @cultw
	.cfi_startproc
# %bb.0:
	xorl	%eax, %eax
	cmpl	%esi, %edi
	setb	%al
	retq
.Lfunc_end0:
	.size	cultw, .Lfunc_end0-cultw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
