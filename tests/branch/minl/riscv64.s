.text
.balign 16
.globl minl
minl:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	mv t0, a1
	slt t1, a0, t0
	bnez t1, .L2
	mv a0, t0
.L2:
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type minl, @function
.size minl, .-minl
/* end function minl */

.section .note.GNU-stack,"",@progbits
