.text
.balign 16
.globl extsw
extsw:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	sxtw	x0, w0
	ldp	x29, x30, [sp], 16
	ret
.type extsw, @function
.size extsw, .-extsw
/* end function extsw */

.section .note.GNU-stack,"",@progbits
