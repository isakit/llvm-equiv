	.text
	.file	"func.ll"
	.globl	signw                           // -- Begin function signw
	.p2align	2
	.type	signw,@function
signw:                                  // @signw
	.cfi_startproc
// %bb.0:                               // %start
	cmp	w0, #0
	csetm	w8, ne
	csinc	w0, w8, wzr, le
	ret
.Lfunc_end0:
	.size	signw, .Lfunc_end0-signw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
