	.text
	.file	"func.ll"
	.globl	ceqw                            // -- Begin function ceqw
	.p2align	2
	.type	ceqw,@function
ceqw:                                   // @ceqw
	.cfi_startproc
// %bb.0:
	cmp	w0, w1
	cset	w0, eq
	ret
.Lfunc_end0:
	.size	ceqw, .Lfunc_end0-ceqw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
