	.text
	.file	"func.ll"
	.globl	csltw                           // -- Begin function csltw
	.p2align	2
	.type	csltw,@function
csltw:                                  // @csltw
	.cfi_startproc
// %bb.0:
	cmp	w0, w1
	cset	w0, lt
	ret
.Lfunc_end0:
	.size	csltw, .Lfunc_end0-csltw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
