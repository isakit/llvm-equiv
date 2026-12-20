.text
.balign 16
.globl minus1
minus1:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	li a0, -1
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type minus1, @function
.size minus1, .-minus1
/* end function minus1 */

.section .note.GNU-stack,"",@progbits
