	.text
	.file	"func.ll"
	.globl	absw                            // -- Begin function absw
	.p2align	2
	.type	absw,@function
absw:                                   // @absw
	.cfi_startproc
// %bb.0:                               // %start
	cmp	w0, #0
	cneg	w0, w0, mi
	ret
.Lfunc_end0:
	.size	absw, .Lfunc_end0-absw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
