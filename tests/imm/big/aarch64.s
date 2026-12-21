	.text
	.file	"func.ll"
	.globl	big                             // -- Begin function big
	.p2align	2
	.type	big,@function
big:                                    // @big
	.cfi_startproc
// %bb.0:
	mov	x0, #52719                      // =0xcdef
	movk	x0, #35243, lsl #16
	movk	x0, #17767, lsl #32
	movk	x0, #291, lsl #48
	ret
.Lfunc_end0:
	.size	big, .Lfunc_end0-big
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
