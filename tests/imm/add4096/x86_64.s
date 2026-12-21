	.text
	.file	"func.ll"
	.globl	add4096                         # -- Begin function add4096
	.p2align	4, 0x90
	.type	add4096,@function
add4096:                                # @add4096
	.cfi_startproc
# %bb.0:
                                        # kill: def $edi killed $edi def $rdi
	leal	4096(%rdi), %eax
	retq
.Lfunc_end0:
	.size	add4096, .Lfunc_end0-add4096
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
