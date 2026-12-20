.text
.balign 16
.globl lowword
lowword:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	sext.w t0, a0
	addw a0, t0, a1
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type lowword, @function
.size lowword, .-lowword
/* end function lowword */

.section .note.GNU-stack,"",@progbits
