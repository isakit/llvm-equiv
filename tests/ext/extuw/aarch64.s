.text
.balign 16
.globl extuw
extuw:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	w0, w0
	ldp	x29, x30, [sp], 16
	ret
.type extuw, @function
.size extuw, .-extuw
/* end function extuw */

.section .note.GNU-stack,"",@progbits
