	.text
	.file	"func.ll"
	.globl	extsw                           // -- Begin function extsw
	.p2align	2
	.type	extsw,@function
extsw:                                  // @extsw
	.cfi_startproc
// %bb.0:
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x0, w0
	ret
.Lfunc_end0:
	.size	extsw, .Lfunc_end0-extsw
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
