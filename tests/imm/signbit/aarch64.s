.text
.balign 16
.globl signbit
signbit:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	w0, #-2147483648
	ldp	x29, x30, [sp], 16
	ret
.type signbit, @function
.size signbit, .-signbit
/* end function signbit */

.section .note.GNU-stack,"",@progbits
