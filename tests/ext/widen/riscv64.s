.text
.balign 16
.globl widen
widen:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	addw t0, a0, a1
	sext.w a0, t0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type widen, @function
.size widen, .-widen
/* end function widen */

.section .note.GNU-stack,"",@progbits
