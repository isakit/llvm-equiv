	.text
	.file	"func.ll"
	.globl	lowword                         // -- Begin function lowword
	.p2align	2
	.type	lowword,@function
lowword:                                // @lowword
	.cfi_startproc
// %bb.0:
	add	w0, w0, w1
	ret
.Lfunc_end0:
	.size	lowword, .Lfunc_end0-lowword
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
