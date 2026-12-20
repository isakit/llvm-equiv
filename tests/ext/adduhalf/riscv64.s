.text
.balign 16
.globl adduhalf
adduhalf:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	zext.h t0, a1
	addw a0, a0, t0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type adduhalf, @function
.size adduhalf, .-adduhalf
/* end function adduhalf */

.section .note.GNU-stack,"",@progbits
