	.text
	.file	"func.ll"
	.globl	subl                            // -- Begin function subl
	.p2align	2
	.type	subl,@function
subl:                                   // @subl
	.cfi_startproc
// %bb.0:
	sub	x0, x0, x1
	ret
.Lfunc_end0:
	.size	subl, .Lfunc_end0-subl
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
