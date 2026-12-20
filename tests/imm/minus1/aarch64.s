.text
.balign 16
.globl minus1
minus1:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	x0, #-1
	ldp	x29, x30, [sp], 16
	ret
.type minus1, @function
.size minus1, .-minus1
/* end function minus1 */

.section .note.GNU-stack,"",@progbits
