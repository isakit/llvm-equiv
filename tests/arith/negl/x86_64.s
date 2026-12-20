.text
.balign 16
.globl negl
negl:
	endbr64
	movq %rdi, %rax
	negq %rax
	ret
.type negl, @function
.size negl, .-negl
/* end function negl */

.section .note.GNU-stack,"",@progbits
