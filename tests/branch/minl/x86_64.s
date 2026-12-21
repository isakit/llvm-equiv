	.text
	.file	"func.ll"
	.globl	minl                            # -- Begin function minl
	.p2align	4, 0x90
	.type	minl,@function
minl:                                   # @minl
	.cfi_startproc
# %bb.0:                                # %start
	movq	%rdi, %rax
	cmpq	%rsi, %rdi
	jl	.LBB0_2
# %bb.1:                                # %second
	movq	%rsi, %rax
.LBB0_2:                                # %done
	retq
.Lfunc_end0:
	.size	minl, .Lfunc_end0-minl
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
