	.text
	.file	"func.ll"
	.globl	extuh                           // -- Begin function extuh
	.p2align	2
	.type	extuh,@function
extuh:                                  // @extuh
	.cfi_startproc
// %bb.0:
	and	w0, w0, #0xffff
	ret
.Lfunc_end0:
	.size	extuh, .Lfunc_end0-extuh
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
