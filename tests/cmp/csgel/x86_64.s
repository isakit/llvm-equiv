	.text
	.file	"func.ll"
	.globl	csgel                           # -- Begin function csgel
	.p2align	4, 0x90
	.type	csgel,@function
csgel:                                  # @csgel
	.cfi_startproc
# %bb.0:
	xorl	%eax, %eax
	cmpq	%rsi, %rdi
	setge	%al
	retq
.Lfunc_end0:
	.size	csgel, .Lfunc_end0-csgel
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
