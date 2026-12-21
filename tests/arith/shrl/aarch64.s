	.text
	.file	"func.ll"
	.globl	shrl                            // -- Begin function shrl
	.p2align	2
	.type	shrl,@function
shrl:                                   // @shrl
	.cfi_startproc
// %bb.0:
                                        // kill: def $w1 killed $w1 def $x1
	lsr	x0, x0, x1
	ret
.Lfunc_end0:
	.size	shrl, .Lfunc_end0-shrl
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
