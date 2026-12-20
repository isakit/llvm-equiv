.text
.balign 16
.globl extuh
extuh:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	zext.h a0, a0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type extuh, @function
.size extuh, .-extuh
/* end function extuh */

.section .note.GNU-stack,"",@progbits
