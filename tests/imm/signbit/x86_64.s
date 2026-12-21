	.text
	.file	"func.ll"
	.globl	signbit                         # -- Begin function signbit
	.p2align	4, 0x90
	.type	signbit,@function
signbit:                                # @signbit
	.cfi_startproc
# %bb.0:
	movl	$-2147483648, %eax              # imm = 0x80000000
	retq
.Lfunc_end0:
	.size	signbit, .Lfunc_end0-signbit
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
