	.text
	.file	"func.ll"
	.globl	jnzlong                         // -- Begin function jnzlong
	.p2align	2
	.type	jnzlong,@function
jnzlong:                                // @jnzlong
	.cfi_startproc
// %bb.0:                               // %start
	cmp	x0, #0
	cset	w0, ne
	ret
.Lfunc_end0:
	.size	jnzlong, .Lfunc_end0-jnzlong
	.cfi_endproc
                                        // -- End function
	.section	".note.GNU-stack","",@progbits
