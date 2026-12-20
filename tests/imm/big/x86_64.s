.text
.balign 16
.globl big
big:
	endbr64
	movq $81985529216486895, %rax
	ret
.type big, @function
.size big, .-big
/* end function big */

.section .note.GNU-stack,"",@progbits
