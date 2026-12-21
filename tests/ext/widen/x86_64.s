	.text
	.file	"func.ll"
	.globl	widen                           # -- Begin function widen
	.p2align	4, 0x90
	.type	widen,@function
widen:                                  # @widen
	.cfi_startproc
# %bb.0:
	addl	%esi, %edi
	movslq	%edi, %rax
	retq
.Lfunc_end0:
	.size	widen, .Lfunc_end0-widen
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
