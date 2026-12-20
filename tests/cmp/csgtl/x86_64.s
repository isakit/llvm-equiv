.text
.balign 16
.globl csgtl
csgtl:
	endbr64
	cmpq %rsi, %rdi
	setg %al
	movzbl %al, %eax
	ret
.type csgtl, @function
.size csgtl, .-csgtl
/* end function csgtl */

.section .note.GNU-stack,"",@progbits
