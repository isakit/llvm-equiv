	.text
	.file	"func.ll"
	.globl	add4096                         // -- Begin function add4096
	.p2align	2
	.type	add4096,@function
add4096:                                // @add4096
	.cfi_startproc
// %bb.0:
	add	w0, w0, #1, lsl #12             // =4096
	ret
.Lfunc_end0:
	.size	add4096, .Lfunc_end0-add4096
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
