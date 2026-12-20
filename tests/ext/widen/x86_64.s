.text
.balign 16
.globl widen
widen:
	endbr64
	movl %edi, %eax
	addl %esi, %eax
	movslq %eax, %rax
	ret
.type widen, @function
.size widen, .-widen
/* end function widen */

.section .note.GNU-stack,"",@progbits
