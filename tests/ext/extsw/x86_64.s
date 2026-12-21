	.text
	.file	"func.ll"
	.globl	extsw                           # -- Begin function extsw
	.p2align	4, 0x90
	.type	extsw,@function
extsw:                                  # @extsw
	.cfi_startproc
# %bb.0:
	movslq	%edi, %rax
	retq
.Lfunc_end0:
	.size	extsw, .Lfunc_end0-extsw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
