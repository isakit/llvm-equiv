.text
.balign 16
.globl minl
minl:
	endbr64
	cmpq %rsi, %rdi
	mov %rdi, %rax
	cmovge %rsi, %rax
	ret
.type minl, @function
.size minl, .-minl
/* end function minl */

.section .note.GNU-stack,"",@progbits
