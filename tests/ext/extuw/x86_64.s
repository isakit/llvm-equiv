.text
.balign 16
.globl extuw
extuw:
	endbr64
	movl %edi, %eax
	ret
.type extuw, @function
.size extuw, .-extuw
/* end function extuw */

.section .note.GNU-stack,"",@progbits
