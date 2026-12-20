.text
.balign 16
.globl mulw
mulw:
	endbr64
	movl %edi, %eax
	imull %esi, %eax
	ret
.type mulw, @function
.size mulw, .-mulw
/* end function mulw */

.section .note.GNU-stack,"",@progbits
