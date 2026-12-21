	.text
	.file	"func.ll"
	.globl	umaxl                           // -- Begin function umaxl
	.p2align	2
	.type	umaxl,@function
umaxl:                                  // @umaxl
	.cfi_startproc
// %bb.0:                               // %start
	cmp	x0, x1
	csel	x0, x0, x1, hi
	ret
.Lfunc_end0:
	.size	umaxl, .Lfunc_end0-umaxl
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
