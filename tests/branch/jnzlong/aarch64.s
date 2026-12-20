.text
.balign 16
.globl jnzlong
jnzlong:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	w0, #0
	bne	.L2
	mov	w0, #0
	b	.L3
.L2:
	mov	w0, #1
.L3:
	ldp	x29, x30, [sp], 16
	ret
.type jnzlong, @function
.size jnzlong, .-jnzlong
/* end function jnzlong */

.section .note.GNU-stack,"",@progbits
