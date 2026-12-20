.text
.balign 16
.globl add4096
add4096:
	endbr64
	movl %edi, %eax
	addl $4096, %eax
	ret
.type add4096, @function
.size add4096, .-add4096
/* end function add4096 */

.section .note.GNU-stack,"",@progbits
