.text
.balign 16
.globl xorimm
xorimm:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	w1, #21845
	eor	w0, w0, w1
	ldp	x29, x30, [sp], 16
	ret
.type xorimm, @function
.size xorimm, .-xorimm
/* end function xorimm */

.section .note.GNU-stack,"",@progbits
