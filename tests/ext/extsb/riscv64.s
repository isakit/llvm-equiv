.text
.balign 16
.globl extsb
extsb:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	sext.b a0, a0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type extsb, @function
.size extsb, .-extsb
/* end function extsb */

.section .note.GNU-stack,"",@progbits
