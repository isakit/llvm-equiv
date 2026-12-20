.text
.balign 16
.globl add2048
add2048:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	li t0, 2048
	add a0, a0, t0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type add2048, @function
.size add2048, .-add2048
/* end function add2048 */

.section .note.GNU-stack,"",@progbits
