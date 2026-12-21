	.text
	.file	"func.ll"
	.globl	addw                            // -- Begin function addw
	.p2align	2
	.type	addw,@function
addw:                                   // @addw
	.cfi_startproc
// %bb.0:
	add	w0, w0, w1
	ret
.Lfunc_end0:
	.size	addw, .Lfunc_end0-addw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
