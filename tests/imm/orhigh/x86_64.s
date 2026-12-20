.text
.balign 16
.globl orhigh
orhigh:
	endbr64
	movq $4294967296, %rax
	orq %rdi, %rax
	ret
.type orhigh, @function
.size orhigh, .-orhigh
/* end function orhigh */

.section .note.GNU-stack,"",@progbits
