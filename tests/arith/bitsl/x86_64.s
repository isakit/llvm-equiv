	.text
	.file	"func.ll"
	.globl	bitsl                           # -- Begin function bitsl
	.p2align	4, 0x90
	.type	bitsl,@function
bitsl:                                  # @bitsl
	.cfi_startproc
# %bb.0:
	movq	%rsi, %rax
	andq	%rdi, %rax
	orq	%rdx, %rax
	xorq	%rdi, %rax
	retq
.Lfunc_end0:
	.size	bitsl, .Lfunc_end0-bitsl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
