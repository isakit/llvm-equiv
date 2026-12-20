.text
.balign 16
.globl shrl
shrl:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	lsr	x0, x0, x1
	ldp	x29, x30, [sp], 16
	ret
.type shrl, @function
.size shrl, .-shrl
/* end function shrl */

.section .note.GNU-stack,"",@progbits
