.text
.balign 16
.globl sarw
sarw:
	endbr64
	movl %esi, %ecx
	movl %edi, %eax
	sarl %cl, %eax
	ret
.type sarw, @function
.size sarw, .-sarw
/* end function sarw */

.section .note.GNU-stack,"",@progbits
