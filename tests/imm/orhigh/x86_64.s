	.text
	.file	"func.ll"
	.globl	orhigh                          # -- Begin function orhigh
	.p2align	4, 0x90
	.type	orhigh,@function
orhigh:                                 # @orhigh
	.cfi_startproc
# %bb.0:
	movabsq	$4294967296, %rax               # imm = 0x100000000
	orq	%rdi, %rax
	retq
.Lfunc_end0:
	.size	orhigh, .Lfunc_end0-orhigh
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
