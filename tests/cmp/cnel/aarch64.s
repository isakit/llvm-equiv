	.text
	.file	"func.ll"
	.globl	cnel                            // -- Begin function cnel
	.p2align	2
	.type	cnel,@function
cnel:                                   // @cnel
	.cfi_startproc
// %bb.0:
	cmp	x0, x1
	cset	w0, ne
	ret
.Lfunc_end0:
	.size	cnel, .Lfunc_end0-cnel
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
