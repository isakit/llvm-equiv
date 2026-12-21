	.text
	.file	"func.ll"
	.globl	lowword                         # -- Begin function lowword
	.p2align	4, 0x90
	.type	lowword,@function
lowword:                                # @lowword
	.cfi_startproc
# %bb.0:
                                        # kill: def $esi killed $esi def $rsi
	leal	(%rdi,%rsi), %eax
	retq
.Lfunc_end0:
	.size	lowword, .Lfunc_end0-lowword
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
