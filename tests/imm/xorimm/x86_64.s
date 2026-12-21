	.text
	.file	"func.ll"
	.globl	xorimm                          # -- Begin function xorimm
	.p2align	4, 0x90
	.type	xorimm,@function
xorimm:                                 # @xorimm
	.cfi_startproc
# %bb.0:
	movl	%edi, %eax
	xorl	$21845, %eax                    # imm = 0x5555
	retq
.Lfunc_end0:
	.size	xorimm, .Lfunc_end0-xorimm
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
