.text
.balign 16
.globl subneg2049
subneg2049:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	li t0, -2049
	add a0, a0, t0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type subneg2049, @function
.size subneg2049, .-subneg2049
/* end function subneg2049 */

.section .note.GNU-stack,"",@progbits
