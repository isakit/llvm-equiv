.text
.balign 16
.globl signbit
signbit:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	li a0, -2147483648
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type signbit, @function
.size signbit, .-signbit
/* end function signbit */

.section .note.GNU-stack,"",@progbits
