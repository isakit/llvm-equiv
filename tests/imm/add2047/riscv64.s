.text
.balign 16
.globl add2047
add2047:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	add a0, a0, 2047
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type add2047, @function
.size add2047, .-add2047
/* end function add2047 */

.section .note.GNU-stack,"",@progbits
