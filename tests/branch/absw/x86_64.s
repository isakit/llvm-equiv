	.text
	.file	"func.ll"
	.globl	absw                            # -- Begin function absw
	.p2align	4, 0x90
	.type	absw,@function
absw:                                   # @absw
	.cfi_startproc
# %bb.0:                                # %start
	movl	%edi, %eax
	testl	%edi, %edi
	js	.LBB0_1
# %bb.2:                                # %p
	retq
.LBB0_1:                                # %n
	negl	%eax
	retq
.Lfunc_end0:
	.size	absw, .Lfunc_end0-absw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
