	.text
	.file	"func.ll"
	.globl	andmask                         # -- Begin function andmask
	.p2align	4, 0x90
	.type	andmask,@function
andmask:                                # @andmask
	.cfi_startproc
# %bb.0:
	movabsq	$1095216660735, %rax            # imm = 0xFF000000FF
	andq	%rdi, %rax
	retq
.Lfunc_end0:
	.size	andmask, .Lfunc_end0-andmask
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
