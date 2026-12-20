.text
.balign 16
.globl extsb
extsb:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	sxtb	w0, w0
	ldp	x29, x30, [sp], 16
	ret
.type extsb, @function
.size extsb, .-extsb
/* end function extsb */

.section .note.GNU-stack,"",@progbits
