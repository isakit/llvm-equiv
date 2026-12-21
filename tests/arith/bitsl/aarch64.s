	.text
	.file	"func.ll"
	.globl	bitsl                           // -- Begin function bitsl
	.p2align	2
	.type	bitsl,@function
bitsl:                                  // @bitsl
	.cfi_startproc
// %bb.0:
	and	x8, x0, x1
	orr	x8, x8, x2
	eor	x0, x8, x0
	ret
.Lfunc_end0:
	.size	bitsl, .Lfunc_end0-bitsl
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
