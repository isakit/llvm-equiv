	.text
	.file	"func.ll"
	.globl	minl                            // -- Begin function minl
	.p2align	2
	.type	minl,@function
minl:                                   // @minl
	.cfi_startproc
// %bb.0:                               // %start
	cmp	x0, x1
	csel	x0, x0, x1, lt
	ret
.Lfunc_end0:
	.size	minl, .Lfunc_end0-minl
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
