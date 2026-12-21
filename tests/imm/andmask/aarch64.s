	.text
	.file	"func.ll"
	.globl	andmask                         // -- Begin function andmask
	.p2align	2
	.type	andmask,@function
andmask:                                // @andmask
	.cfi_startproc
// %bb.0:
	and	x0, x0, #0xff000000ff
	ret
.Lfunc_end0:
	.size	andmask, .Lfunc_end0-andmask
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
