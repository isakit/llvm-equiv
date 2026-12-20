.text
.balign 16
.globl addw
addw:
	endbr64
	movl %edi, %eax
	addl %esi, %eax
	ret
.type addw, @function
.size addw, .-addw
/* end function addw */

.section .note.GNU-stack,"",@progbits
