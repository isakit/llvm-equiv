.text
.balign 16
.globl mulw
mulw:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	mulw a0, a0, a1
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type mulw, @function
.size mulw, .-mulw
/* end function mulw */

.section .note.GNU-stack,"",@progbits
