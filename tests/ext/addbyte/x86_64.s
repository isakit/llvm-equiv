	.text
	.file	"func.ll"
	.globl	addbyte                         # -- Begin function addbyte
	.p2align	4, 0x90
	.type	addbyte,@function
addbyte:                                # @addbyte
	.cfi_startproc
# %bb.0:
                                        # kill: def $esi killed $esi def $rsi
                                        # kill: def $edi killed $edi def $rdi
	leal	(%rdi,%rsi), %eax
	retq
.Lfunc_end0:
	.size	addbyte, .Lfunc_end0-addbyte
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
