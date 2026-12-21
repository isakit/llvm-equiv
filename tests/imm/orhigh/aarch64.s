	.text
	.file	"func.ll"
	.globl	orhigh                          // -- Begin function orhigh
	.p2align	2
	.type	orhigh,@function
orhigh:                                 // @orhigh
	.cfi_startproc
// %bb.0:
	orr	x0, x0, #0x100000000
	ret
.Lfunc_end0:
	.size	orhigh, .Lfunc_end0-orhigh
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
