.text
.balign 16
.globl add2047
add2047:
	endbr64
	movq %rdi, %rax
	addq $2047, %rax
	ret
.type add2047, @function
.size add2047, .-add2047
/* end function add2047 */

.section .note.GNU-stack,"",@progbits
