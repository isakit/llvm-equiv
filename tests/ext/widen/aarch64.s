	.text
	.file	"func.ll"
	.globl	widen                           // -- Begin function widen
	.p2align	2
	.type	widen,@function
widen:                                  // @widen
	.cfi_startproc
// %bb.0:
	add	w8, w0, w1
	sxtw	x0, w8
	ret
.Lfunc_end0:
	.size	widen, .Lfunc_end0-widen
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
