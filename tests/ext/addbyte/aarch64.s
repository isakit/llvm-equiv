.text
.balign 16
.globl addbyte
addbyte:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	sxtb	w1, w1
	add	w0, w0, w1
	ldp	x29, x30, [sp], 16
	ret
.type addbyte, @function
.size addbyte, .-addbyte
/* end function addbyte */

.section .note.GNU-stack,"",@progbits
