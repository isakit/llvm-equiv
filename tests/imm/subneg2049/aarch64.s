.text
.balign 16
.globl subneg2049
subneg2049:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	x1, #-2049
	add	x0, x0, x1
	ldp	x29, x30, [sp], 16
	ret
.type subneg2049, @function
.size subneg2049, .-subneg2049
/* end function subneg2049 */

.section .note.GNU-stack,"",@progbits
