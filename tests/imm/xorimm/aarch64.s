	.text
	.file	"func.ll"
	.globl	xorimm                          // -- Begin function xorimm
	.p2align	2
	.type	xorimm,@function
xorimm:                                 // @xorimm
	.cfi_startproc
// %bb.0:
	mov	w8, #21845                      // =0x5555
	eor	w0, w0, w8
	ret
.Lfunc_end0:
	.size	xorimm, .Lfunc_end0-xorimm
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
