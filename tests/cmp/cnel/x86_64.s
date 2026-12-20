.text
.balign 16
.globl cnel
cnel:
	endbr64
	cmpq %rsi, %rdi
	setnz %al
	movzbl %al, %eax
	ret
.type cnel, @function
.size cnel, .-cnel
/* end function cnel */

.section .note.GNU-stack,"",@progbits
