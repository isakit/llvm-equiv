.text
.balign 16
.globl subl
subl:
	endbr64
	movq %rdi, %rax
	subq %rsi, %rax
	ret
.type subl, @function
.size subl, .-subl
/* end function subl */

.section .note.GNU-stack,"",@progbits
