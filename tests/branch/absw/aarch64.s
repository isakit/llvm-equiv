.text
.balign 16
.globl absw
absw:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	w0, #0
	bge	.L2
	mov	w1, #0
	sub	w0, w1, w0
.L2:
	ldp	x29, x30, [sp], 16
	ret
.type absw, @function
.size absw, .-absw
/* end function absw */

.section .note.GNU-stack,"",@progbits
