.text
.balign 16
.globl add4096
add4096:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	w1, #4096
	add	w0, w0, w1
	ldp	x29, x30, [sp], 16
	ret
.type add4096, @function
.size add4096, .-add4096
/* end function add4096 */

.section .note.GNU-stack,"",@progbits
