.text
.balign 16
.globl bitsl
bitsl:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	and	x1, x0, x1
	orr	x1, x2, x1
	eor	x0, x0, x1
	ldp	x29, x30, [sp], 16
	ret
.type bitsl, @function
.size bitsl, .-bitsl
/* end function bitsl */

.section .note.GNU-stack,"",@progbits
