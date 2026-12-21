	.text
	.file	"func.ll"
	.globl	umaxl                           # -- Begin function umaxl
	.p2align	4, 0x90
	.type	umaxl,@function
umaxl:                                  # @umaxl
	.cfi_startproc
# %bb.0:                                # %start
	cmpq	%rsi, %rdi
	jbe	.LBB0_2
# %bb.1:                                # %first
	movq	%rdi, %rax
	retq
.LBB0_2:                                # %second
	movq	%rsi, %rax
	retq
.Lfunc_end0:
	.size	umaxl, .Lfunc_end0-umaxl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
