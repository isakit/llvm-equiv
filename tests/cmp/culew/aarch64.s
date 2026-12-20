.text
.balign 16
.globl culew
culew:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	cmp	w0, w1
	cset	w0, ls
	ldp	x29, x30, [sp], 16
	ret
.type culew, @function
.size culew, .-culew
/* end function culew */

.section .note.GNU-stack,"",@progbits
