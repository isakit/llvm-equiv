.text
.balign 16
.globl cnel
cnel:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	x0, x1
	cset	w0, ne
	ldp	x29, x30, [sp], 16
	ret
.type cnel, @function
.size cnel, .-cnel
/* end function cnel */

.section .note.GNU-stack,"",@progbits
