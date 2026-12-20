.text
.balign 16
.globl csltw
csltw:
	endbr64
	cmpl %esi, %edi
	setl %al
	movzbl %al, %eax
	ret
.type csltw, @function
.size csltw, .-csltw
/* end function csltw */

.section .note.GNU-stack,"",@progbits
