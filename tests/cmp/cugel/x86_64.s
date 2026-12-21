	.text
	.file	"func.ll"
	.globl	cugel                           # -- Begin function cugel
	.p2align	4, 0x90
	.type	cugel,@function
cugel:                                  # @cugel
	.cfi_startproc
# %bb.0:
	xorl	%eax, %eax
	cmpq	%rsi, %rdi
	setae	%al
	retq
.Lfunc_end0:
	.size	cugel, .Lfunc_end0-cugel
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
