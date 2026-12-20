.text
.balign 16
.globl cultw
cultw:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	w0, w1
	cset	w0, cc
	ldp	x29, x30, [sp], 16
	ret
.type cultw, @function
.size cultw, .-cultw
/* end function cultw */

.section .note.GNU-stack,"",@progbits
