.text
.balign 16
.globl ceqw
ceqw:
	endbr64
	cmpl %esi, %edi
	setz %al
	movzbl %al, %eax
	ret
.type ceqw, @function
.size ceqw, .-ceqw
/* end function ceqw */

.section .note.GNU-stack,"",@progbits
