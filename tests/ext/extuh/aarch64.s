.text
.balign 16
.globl extuh
extuh:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	uxth	w0, w0
	ldp	x29, x30, [sp], 16
	ret
.type extuh, @function
.size extuh, .-extuh
/* end function extuh */

.section .note.GNU-stack,"",@progbits
