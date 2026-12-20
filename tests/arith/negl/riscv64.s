.text
.balign 16
.globl negl
negl:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	neg a0, a0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type negl, @function
.size negl, .-negl
/* end function negl */

.section .note.GNU-stack,"",@progbits
