.text
.balign 16
.globl signw
signw:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	w0, #0
	bgt	.L4
	cmp	w0, #0
	beq	.L3
	mov	w0, #-1
	b	.L5
.L3:
	mov	w0, #0
	b	.L5
.L4:
	mov	w0, #1
.L5:
	ldp	x29, x30, [sp], 16
	ret
.type signw, @function
.size signw, .-signw
/* end function signw */

.section .note.GNU-stack,"",@progbits
