	.text
	.file	"func.ll"
	.globl	adduhalf                        # -- Begin function adduhalf
	.p2align	4, 0x90
	.type	adduhalf,@function
adduhalf:                               # @adduhalf
	.cfi_startproc
# %bb.0:
                                        # kill: def $esi killed $esi def $rsi
                                        # kill: def $edi killed $edi def $rdi
	leal	(%rdi,%rsi), %eax
	retq
.Lfunc_end0:
	.size	adduhalf, .Lfunc_end0-adduhalf
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
