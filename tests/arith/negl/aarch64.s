.text
.balign 16
.globl negl
negl:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	neg	x0, x0
	ldp	x29, x30, [sp], 16
	ret
.type negl, @function
.size negl, .-negl
/* end function negl */

.section .note.GNU-stack,"",@progbits
