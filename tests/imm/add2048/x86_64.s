.text
.balign 16
.globl add2048
add2048:
	endbr64
	movq %rdi, %rax
	addq $2048, %rax
	ret
.type add2048, @function
.size add2048, .-add2048
/* end function add2048 */

.section .note.GNU-stack,"",@progbits
