.text
.balign 16
.globl lowword
lowword:
	endbr64
	movl %edi, %eax
	addl %esi, %eax
	ret
.type lowword, @function
.size lowword, .-lowword
/* end function lowword */

.section .note.GNU-stack,"",@progbits
