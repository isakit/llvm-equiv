.text
.balign 16
.globl andmask
andmask:
	hint	#34
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	x1, #1095216660735
	and	x0, x0, x1
	ldp	x29, x30, [sp], 16
	ret
.type andmask, @function
.size andmask, .-andmask
/* end function andmask */

.section .note.GNU-stack,"",@progbits
