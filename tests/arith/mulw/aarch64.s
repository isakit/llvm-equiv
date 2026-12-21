	.text
	.file	"func.ll"
	.globl	mulw                            // -- Begin function mulw
	.p2align	2
	.type	mulw,@function
mulw:                                   // @mulw
	.cfi_startproc
// %bb.0:
	mul	w0, w0, w1
	ret
.Lfunc_end0:
	.size	mulw, .Lfunc_end0-mulw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
