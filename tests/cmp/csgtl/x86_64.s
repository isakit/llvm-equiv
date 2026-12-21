	.text
	.file	"func.ll"
	.globl	csgtl                           # -- Begin function csgtl
	.p2align	4, 0x90
	.type	csgtl,@function
csgtl:                                  # @csgtl
	.cfi_startproc
# %bb.0:
	xorl	%eax, %eax
	cmpq	%rsi, %rdi
	setg	%al
	retq
.Lfunc_end0:
	.size	csgtl, .Lfunc_end0-csgtl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
