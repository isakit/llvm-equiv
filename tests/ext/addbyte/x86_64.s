.text
.balign 16
.globl addbyte
addbyte:
	endbr64
	movsbl %sil, %eax
	addl %edi, %eax
	ret
.type addbyte, @function
.size addbyte, .-addbyte
/* end function addbyte */

.section .note.GNU-stack,"",@progbits
