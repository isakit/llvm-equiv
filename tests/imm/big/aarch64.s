.text
.balign 16
.globl big
big:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	x0, #52719
	movk	x0, #0x89ab, lsl #16
	movk	x0, #0x4567, lsl #32
	movk	x0, #0x123, lsl #48
	ldp	x29, x30, [sp], 16
	ret
.type big, @function
.size big, .-big
/* end function big */

.section .note.GNU-stack,"",@progbits
