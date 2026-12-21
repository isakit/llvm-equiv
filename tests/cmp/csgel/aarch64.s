	.text
	.file	"func.ll"
	.globl	csgel                           // -- Begin function csgel
	.p2align	2
	.type	csgel,@function
csgel:                                  // @csgel
	.cfi_startproc
// %bb.0:
	cmp	x0, x1
	cset	w0, ge
	ret
.Lfunc_end0:
	.size	csgel, .Lfunc_end0-csgel
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
