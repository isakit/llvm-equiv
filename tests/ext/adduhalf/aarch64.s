.text
.balign 16
.globl adduhalf
adduhalf:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	uxth	w1, w1
	add	w0, w0, w1
	ldp	x29, x30, [sp], 16
	ret
.type adduhalf, @function
.size adduhalf, .-adduhalf
/* end function adduhalf */

.section .note.GNU-stack,"",@progbits
