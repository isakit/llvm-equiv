.text
.balign 16
.globl cnel
cnel:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	xor t0, a0, a1
	snez a0, t0
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type cnel, @function
.size cnel, .-cnel
/* end function cnel */

.section .note.GNU-stack,"",@progbits
