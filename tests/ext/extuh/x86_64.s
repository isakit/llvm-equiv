.text
.balign 16
.globl extuh
extuh:
	endbr64
	movzwl %di, %eax
	ret
.type extuh, @function
.size extuh, .-extuh
/* end function extuh */

.section .note.GNU-stack,"",@progbits
