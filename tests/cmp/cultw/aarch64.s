	.text
	.file	"func.ll"
	.globl	cultw                           // -- Begin function cultw
	.p2align	2
	.type	cultw,@function
cultw:                                  // @cultw
	.cfi_startproc
// %bb.0:
	cmp	w0, w1
	cset	w0, lo
	ret
.Lfunc_end0:
	.size	cultw, .Lfunc_end0-cultw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
