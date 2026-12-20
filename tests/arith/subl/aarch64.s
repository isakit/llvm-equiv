.text
.balign 16
.globl subl
subl:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	sub	x0, x0, x1
	ldp	x29, x30, [sp], 16
	ret
.type subl, @function
.size subl, .-subl
/* end function subl */

.section .note.GNU-stack,"",@progbits
