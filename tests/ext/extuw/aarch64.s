	.text
	.file	"func.ll"
	.globl	extuw                           // -- Begin function extuw
	.p2align	2
	.type	extuw,@function
extuw:                                  // @extuw
	.cfi_startproc
// %bb.0:
	mov	w0, w0
	ret
.Lfunc_end0:
	.size	extuw, .Lfunc_end0-extuw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
