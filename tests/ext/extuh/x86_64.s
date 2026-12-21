	.text
	.file	"func.ll"
	.globl	extuh                           # -- Begin function extuh
	.p2align	4, 0x90
	.type	extuh,@function
extuh:                                  # @extuh
	.cfi_startproc
# %bb.0:
	movzwl	%di, %eax
	retq
.Lfunc_end0:
	.size	extuh, .Lfunc_end0-extuh
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
