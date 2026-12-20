.text
.balign 16
.globl extsw
extsw:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	sext.w a0, a0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type extsw, @function
.size extsw, .-extsw
/* end function extsw */

.section .note.GNU-stack,"",@progbits
