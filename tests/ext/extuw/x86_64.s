	.text
	.file	"func.ll"
	.globl	extuw                           # -- Begin function extuw
	.p2align	4, 0x90
	.type	extuw,@function
extuw:                                  # @extuw
	.cfi_startproc
# %bb.0:
	movl	%edi, %eax
	retq
.Lfunc_end0:
	.size	extuw, .Lfunc_end0-extuw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
