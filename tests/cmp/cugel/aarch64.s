	.text
	.file	"func.ll"
	.globl	cugel                           // -- Begin function cugel
	.p2align	2
	.type	cugel,@function
cugel:                                  // @cugel
	.cfi_startproc
// %bb.0:
	cmp	x0, x1
	cset	w0, hs
	ret
.Lfunc_end0:
	.size	cugel, .Lfunc_end0-cugel
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
