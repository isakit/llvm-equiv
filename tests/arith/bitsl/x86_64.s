.text
.balign 16
.globl bitsl
bitsl:
	endbr64
	movq %rdi, %rax
	andq %rsi, %rax
	orq %rdx, %rax
	xorq %rdi, %rax
	ret
.type bitsl, @function
.size bitsl, .-bitsl
/* end function bitsl */

.section .note.GNU-stack,"",@progbits
