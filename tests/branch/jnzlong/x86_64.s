	.text
	.file	"func.ll"
	.globl	jnzlong                         # -- Begin function jnzlong
	.p2align	4, 0x90
	.type	jnzlong,@function
jnzlong:                                # @jnzlong
	.cfi_startproc
# %bb.0:                                # %start
	testq	%rdi, %rdi
	je	.LBB0_2
# %bb.1:                                # %t
	movl	$1, %eax
	retq
.LBB0_2:                                # %f
	xorl	%eax, %eax
	retq
.Lfunc_end0:
	.size	jnzlong, .Lfunc_end0-jnzlong
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
