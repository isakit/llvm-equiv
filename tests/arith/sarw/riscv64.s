.text
.balign 16
.globl sarw
sarw:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	sraw a0, a0, a1
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type sarw, @function
.size sarw, .-sarw
/* end function sarw */

.section .note.GNU-stack,"",@progbits
