	.text
	.file	"func.ll"
	.globl	csgtl                           // -- Begin function csgtl
	.p2align	2
	.type	csgtl,@function
csgtl:                                  // @csgtl
	.cfi_startproc
// %bb.0:
	cmp	x0, x1
	cset	w0, gt
	ret
.Lfunc_end0:
	.size	csgtl, .Lfunc_end0-csgtl
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
