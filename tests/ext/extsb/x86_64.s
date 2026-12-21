	.text
	.file	"func.ll"
	.globl	extsb                           # -- Begin function extsb
	.p2align	4, 0x90
	.type	extsb,@function
extsb:                                  # @extsb
	.cfi_startproc
# %bb.0:
	movsbl	%dil, %eax
	retq
.Lfunc_end0:
	.size	extsb, .Lfunc_end0-extsb
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
