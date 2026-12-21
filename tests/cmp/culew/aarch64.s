	.text
	.file	"func.ll"
	.globl	culew                           // -- Begin function culew
	.p2align	2
	.type	culew,@function
culew:                                  // @culew
	.cfi_startproc
// %bb.0:
	cmp	w0, w1
	cset	w0, ls
	ret
.Lfunc_end0:
	.size	culew, .Lfunc_end0-culew
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
