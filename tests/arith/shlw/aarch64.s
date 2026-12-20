.text
.balign 16
.globl shlw
shlw:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	lsl	w0, w0, w1
	ldp	x29, x30, [sp], 16
	ret
.type shlw, @function
.size shlw, .-shlw
/* end function shlw */

.section .note.GNU-stack,"",@progbits
