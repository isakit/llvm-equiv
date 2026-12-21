	.text
	.file	"func.ll"
	.globl	add2048                         # -- Begin function add2048
	.p2align	4, 0x90
	.type	add2048,@function
add2048:                                # @add2048
	.cfi_startproc
# %bb.0:
	leaq	2048(%rdi), %rax
	retq
.Lfunc_end0:
	.size	add2048, .Lfunc_end0-add2048
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
