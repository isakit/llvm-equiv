.text
.balign 16
.globl mulw
mulw:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mul	w0, w0, w1
	ldp	x29, x30, [sp], 16
	ret
.type mulw, @function
.size mulw, .-mulw
/* end function mulw */

.section .note.GNU-stack,"",@progbits
