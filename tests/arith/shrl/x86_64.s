.text
.balign 16
.globl shrl
shrl:
	endbr64
	movl %esi, %ecx
	movq %rdi, %rax
	shrq %cl, %rax
	ret
.type shrl, @function
.size shrl, .-shrl
/* end function shrl */

.section .note.GNU-stack,"",@progbits
