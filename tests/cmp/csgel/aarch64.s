.text
.balign 16
.globl csgel
csgel:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	x0, x1
	cset	w0, ge
	ldp	x29, x30, [sp], 16
	ret
.type csgel, @function
.size csgel, .-csgel
/* end function csgel */

.section .note.GNU-stack,"",@progbits
