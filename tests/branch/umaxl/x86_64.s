.text
.balign 16
.globl umaxl
umaxl:
	endbr64
	movq %rsi, %rcx
	movq %rdi, %rax
	cmpq %rcx, %rax
	ja .Lbb2
	movq %rcx, %rax
.Lbb2:
	ret
.type umaxl, @function
.size umaxl, .-umaxl
/* end function umaxl */

.section .note.GNU-stack,"",@progbits
