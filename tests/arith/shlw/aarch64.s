	.text
	.file	"func.ll"
	.globl	shlw                            // -- Begin function shlw
	.p2align	2
	.type	shlw,@function
shlw:                                   // @shlw
	.cfi_startproc
// %bb.0:
	lsl	w0, w0, w1
	ret
.Lfunc_end0:
	.size	shlw, .Lfunc_end0-shlw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
