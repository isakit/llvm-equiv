.text
.balign 16
.globl bitsl
bitsl:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	and t0, a0, a1
	or t0, a2, t0
	xor a0, a0, t0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type bitsl, @function
.size bitsl, .-bitsl
/* end function bitsl */

.section .note.GNU-stack,"",@progbits
