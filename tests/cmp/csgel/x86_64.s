.text
.balign 16
.globl csgel
csgel:
	endbr64
	cmpq %rsi, %rdi
	setge %al
	movzbl %al, %eax
	ret
.type csgel, @function
.size csgel, .-csgel
/* end function csgel */

.section .note.GNU-stack,"",@progbits
