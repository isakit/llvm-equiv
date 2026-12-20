.text
.balign 16
.globl widen
widen:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	add	w0, w0, w1
	sxtw	x0, w0
	ldp	x29, x30, [sp], 16
	ret
.type widen, @function
.size widen, .-widen
/* end function widen */

.section .note.GNU-stack,"",@progbits
