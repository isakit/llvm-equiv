.text
.balign 16
.globl umaxl
umaxl:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	x0, x1
	bhi	.L2
	mov	x0, x1
.L2:
	ldp	x29, x30, [sp], 16
	ret
.type umaxl, @function
.size umaxl, .-umaxl
/* end function umaxl */

.section .note.GNU-stack,"",@progbits
