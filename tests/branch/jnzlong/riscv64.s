.text
.balign 16
.globl jnzlong
jnzlong:
	sd fp, -16(sp)
	sd ra, -8(sp)
	add fp, sp, -16
	add sp, sp, -16
	sext.w t0, a0
	bnez t0, .L2
	li a0, 0
	j .L3
.L2:
	li a0, 1
.L3:
	add sp, fp, 16
	ld ra, 8(fp)
	ld fp, 0(fp)
	ret
.type jnzlong, @function
.size jnzlong, .-jnzlong
/* end function jnzlong */

.section .note.GNU-stack,"",@progbits
