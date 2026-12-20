.text
.balign 16
.globl sarw
sarw:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	asr	w0, w0, w1
	ldp	x29, x30, [sp], 16
	ret
.type sarw, @function
.size sarw, .-sarw
/* end function sarw */

.section .note.GNU-stack,"",@progbits
