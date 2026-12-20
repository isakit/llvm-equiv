.text
.balign 16
.globl csgtl
csgtl:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	slt a0, a1, a0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type csgtl, @function
.size csgtl, .-csgtl
/* end function csgtl */

.section .note.GNU-stack,"",@progbits
