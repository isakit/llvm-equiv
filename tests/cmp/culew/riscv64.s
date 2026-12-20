.text
.balign 16
.globl culew
culew:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	sltu t0, a1, a0
	xor a0, t0, 1
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type culew, @function
.size culew, .-culew
/* end function culew */

.section .note.GNU-stack,"",@progbits
