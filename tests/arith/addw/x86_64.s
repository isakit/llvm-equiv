	.text
	.file	"func.ll"
	.globl	addw                            # -- Begin function addw
	.p2align	4, 0x90
	.type	addw,@function
addw:                                   # @addw
	.cfi_startproc
# %bb.0:
                                        # kill: def $esi killed $esi def $rsi
                                        # kill: def $edi killed $edi def $rdi
	leal	(%rdi,%rsi), %eax
	retq
.Lfunc_end0:
	.size	addw, .Lfunc_end0-addw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
