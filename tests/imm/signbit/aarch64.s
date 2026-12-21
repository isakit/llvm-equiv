	.text
	.file	"func.ll"
	.globl	signbit                         // -- Begin function signbit
	.p2align	2
	.type	signbit,@function
signbit:                                // @signbit
	.cfi_startproc
// %bb.0:
	mov	w0, #-2147483648                // =0x80000000
	ret
.Lfunc_end0:
	.size	signbit, .Lfunc_end0-signbit
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
