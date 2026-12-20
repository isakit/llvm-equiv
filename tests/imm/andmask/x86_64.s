.text
.balign 16
.globl andmask
andmask:
	endbr64
	movq $1095216660735, %rax
	andq %rdi, %rax
	ret
.type andmask, @function
.size andmask, .-andmask
/* end function andmask */

.section .note.GNU-stack,"",@progbits
