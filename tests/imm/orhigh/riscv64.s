.text
.balign 16
.globl orhigh
orhigh:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	li t0, 4294967296
	or a0, a0, t0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type orhigh, @function
.size orhigh, .-orhigh
/* end function orhigh */

.section .note.GNU-stack,"",@progbits
