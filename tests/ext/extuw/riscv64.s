.text
.balign 16
.globl extuw
extuw:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	zext.w a0, a0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type extuw, @function
.size extuw, .-extuw
/* end function extuw */

.section .note.GNU-stack,"",@progbits
