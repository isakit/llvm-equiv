	.text
	.file	"func.ll"
	.globl	sarw                            // -- Begin function sarw
	.p2align	2
	.type	sarw,@function
sarw:                                   // @sarw
	.cfi_startproc
// %bb.0:
	asr	w0, w0, w1
	ret
.Lfunc_end0:
	.size	sarw, .Lfunc_end0-sarw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
