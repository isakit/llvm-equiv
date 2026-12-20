.text
.balign 16
.globl add2048
add2048:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	x1, #2048
	add	x0, x0, x1
	ldp	x29, x30, [sp], 16
	ret
.type add2048, @function
.size add2048, .-add2048
/* end function add2048 */

.section .note.GNU-stack,"",@progbits
