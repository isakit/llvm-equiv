.text
.balign 16
.globl csgtl
csgtl:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	x0, x1
	cset	w0, gt
	ldp	x29, x30, [sp], 16
	ret
.type csgtl, @function
.size csgtl, .-csgtl
/* end function csgtl */

.section .note.GNU-stack,"",@progbits
