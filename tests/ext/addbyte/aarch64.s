	.text
	.file	"func.ll"
	.globl	addbyte                         // -- Begin function addbyte
	.p2align	2
	.type	addbyte,@function
addbyte:                                // @addbyte
	.cfi_startproc
// %bb.0:
	add	w0, w0, w1
	ret
.Lfunc_end0:
	.size	addbyte, .Lfunc_end0-addbyte
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
