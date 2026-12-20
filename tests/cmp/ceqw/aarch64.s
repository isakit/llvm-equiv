.text
.balign 16
.globl ceqw
ceqw:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	w0, w1
	cset	w0, eq
	ldp	x29, x30, [sp], 16
	ret
.type ceqw, @function
.size ceqw, .-ceqw
/* end function ceqw */

.section .note.GNU-stack,"",@progbits
