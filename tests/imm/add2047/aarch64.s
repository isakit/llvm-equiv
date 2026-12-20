.text
.balign 16
.globl add2047
add2047:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	x1, #2047
	add	x0, x0, x1
	ldp	x29, x30, [sp], 16
	ret
.type add2047, @function
.size add2047, .-add2047
/* end function add2047 */

.section .note.GNU-stack,"",@progbits
