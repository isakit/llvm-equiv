.text
.balign 16
.globl andmask
andmask:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	li t0, 1095216660735
	and a0, a0, t0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type andmask, @function
.size andmask, .-andmask
/* end function andmask */

.section .note.GNU-stack,"",@progbits
