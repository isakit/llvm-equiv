	.text
	.file	"func.ll"
	.globl	add2047                         // -- Begin function add2047
	.p2align	2
	.type	add2047,@function
add2047:                                // @add2047
	.cfi_startproc
// %bb.0:
	add	x0, x0, #2047
	ret
.Lfunc_end0:
	.size	add2047, .Lfunc_end0-add2047
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
