	.text
	.file	"func.ll"
	.globl	signw                           # -- Begin function signw
	.p2align	4, 0x90
	.type	signw,@function
signw:                                  # @signw
	.cfi_startproc
# %bb.0:                                # %start
	testl	%edi, %edi
	jle	.LBB0_1
# %bb.3:                                # %pos
	movl	$1, %eax
	retq
.LBB0_1:                                # %notpos
	je	.LBB0_4
# %bb.2:                                # %negative
	movl	$-1, %eax
	retq
.LBB0_4:                                # %zero
	xorl	%eax, %eax
	retq
.Lfunc_end0:
	.size	signw, .Lfunc_end0-signw
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
