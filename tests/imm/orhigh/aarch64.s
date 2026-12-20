.text
.balign 16
.globl orhigh
orhigh:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	x1, #4294967296
	orr	x0, x0, x1
	ldp	x29, x30, [sp], 16
	ret
.type orhigh, @function
.size orhigh, .-orhigh
/* end function orhigh */

.section .note.GNU-stack,"",@progbits
