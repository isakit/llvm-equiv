	.text
	.file	"func.ll"
	.globl	shlw                            # -- Begin function shlw
	.p2align	4, 0x90
	.type	shlw,@function
shlw:                                   # @shlw
	.cfi_startproc
# %bb.0:
	movl	%esi, %ecx
	movl	%edi, %eax
                                        # kill: def $cl killed $cl killed $ecx
	shll	%cl, %eax
	retq
.Lfunc_end0:
	.size	shlw, .Lfunc_end0-shlw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
