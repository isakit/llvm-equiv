.text
.balign 16
.globl shlw
shlw:
	endbr64
	movl %esi, %ecx
	movl %edi, %eax
	shll %cl, %eax
	ret
.type shlw, @function
.size shlw, .-shlw
/* end function shlw */

.section .note.GNU-stack,"",@progbits
