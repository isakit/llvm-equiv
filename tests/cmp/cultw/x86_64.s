.text
.balign 16
.globl cultw
cultw:
	endbr64
	cmpl %esi, %edi
	setb %al
	movzbl %al, %eax
	ret
.type cultw, @function
.size cultw, .-cultw
/* end function cultw */

.section .note.GNU-stack,"",@progbits
