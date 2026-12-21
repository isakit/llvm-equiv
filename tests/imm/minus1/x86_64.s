	.text
	.file	"func.ll"
	.globl	minus1                          # -- Begin function minus1
	.p2align	4, 0x90
	.type	minus1,@function
minus1:                                 # @minus1
	.cfi_startproc
# %bb.0:
	movq	$-1, %rax
	retq
.Lfunc_end0:
	.size	minus1, .Lfunc_end0-minus1
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
