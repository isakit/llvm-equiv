.text
.balign 16
.globl csltw
csltw:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	w0, w1
	cset	w0, lt
	ldp	x29, x30, [sp], 16
	ret
.type csltw, @function
.size csltw, .-csltw
/* end function csltw */

.section .note.GNU-stack,"",@progbits
