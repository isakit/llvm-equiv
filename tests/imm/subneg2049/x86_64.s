.text
.balign 16
.globl subneg2049
subneg2049:
	endbr64
	movq %rdi, %rax
	addq $-2049, %rax
	ret
.type subneg2049, @function
.size subneg2049, .-subneg2049
/* end function subneg2049 */

.section .note.GNU-stack,"",@progbits
