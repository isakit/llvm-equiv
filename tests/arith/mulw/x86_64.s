	.text
	.file	"func.ll"
	.globl	mulw                            # -- Begin function mulw
	.p2align	4, 0x90
	.type	mulw,@function
mulw:                                   # @mulw
	.cfi_startproc
# %bb.0:
	movl	%edi, %eax
	imull	%esi, %eax
	retq
.Lfunc_end0:
	.size	mulw, .Lfunc_end0-mulw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
