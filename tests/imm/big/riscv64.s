.text
.balign 16
.globl big
big:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	li a0, 81985529216486895
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type big, @function
.size big, .-big
/* end function big */

.section .note.GNU-stack,"",@progbits
