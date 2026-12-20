.text
.balign 16
.globl absw
absw:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	slt t0, a0, 0
	beqz t0, .L2
	li t0, 0
	subw a0, t0, a0
.L2:
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type absw, @function
.size absw, .-absw
/* end function absw */

.section .note.GNU-stack,"",@progbits
