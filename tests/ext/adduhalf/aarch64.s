	.text
	.file	"func.ll"
	.globl	adduhalf                        // -- Begin function adduhalf
	.p2align	2
	.type	adduhalf,@function
adduhalf:                               // @adduhalf
	.cfi_startproc
// %bb.0:
	add	w0, w0, w1
	ret
.Lfunc_end0:
	.size	adduhalf, .Lfunc_end0-adduhalf
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
