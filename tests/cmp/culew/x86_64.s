.text
.balign 16
.globl culew
culew:
	endbr64
	cmpl %esi, %edi
	setbe %al
	movzbl %al, %eax
	ret
.type culew, @function
.size culew, .-culew
/* end function culew */

.section .note.GNU-stack,"",@progbits
