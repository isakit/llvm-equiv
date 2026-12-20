.text
.balign 16
.globl addbyte
addbyte:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	sext.b t0, a1
	addw a0, a0, t0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type addbyte, @function
.size addbyte, .-addbyte
/* end function addbyte */

.section .note.GNU-stack,"",@progbits
