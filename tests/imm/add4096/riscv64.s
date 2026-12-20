.text
.balign 16
.globl add4096
add4096:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	li t0, 4096
	addw a0, a0, t0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type add4096, @function
.size add4096, .-add4096
/* end function add4096 */

.section .note.GNU-stack,"",@progbits
