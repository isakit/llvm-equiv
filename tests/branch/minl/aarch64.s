.text
.balign 16
.globl minl
minl:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	x0, x1
	blt	.L2
	mov	x0, x1
.L2:
	ldp	x29, x30, [sp], 16
	ret
.type minl, @function
.size minl, .-minl
/* end function minl */

.section .note.GNU-stack,"",@progbits
