	.text
	.file	"func.ll"
	.globl	negl                            // -- Begin function negl
	.p2align	2
	.type	negl,@function
negl:                                   // @negl
	.cfi_startproc
// %bb.0:
	neg	x0, x0
	ret
.Lfunc_end0:
	.size	negl, .Lfunc_end0-negl
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
