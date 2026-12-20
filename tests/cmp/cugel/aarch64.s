.text
.balign 16
.globl cugel
cugel:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	x0, x1
	cset	w0, cs
	ldp	x29, x30, [sp], 16
	ret
.type cugel, @function
.size cugel, .-cugel
/* end function cugel */

.section .note.GNU-stack,"",@progbits
