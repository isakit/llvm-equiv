	.text
	.file	"func.ll"
	.globl	minus1                          // -- Begin function minus1
	.p2align	2
	.type	minus1,@function
minus1:                                 // @minus1
	.cfi_startproc
// %bb.0:
	mov	x0, #-1                         // =0xffffffffffffffff
	ret
.Lfunc_end0:
	.size	minus1, .Lfunc_end0-minus1
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
