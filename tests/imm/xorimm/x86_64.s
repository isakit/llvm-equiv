.text
.balign 16
.globl xorimm
xorimm:
	endbr64
	movl %edi, %eax
	xorl $21845, %eax
	ret
.type xorimm, @function
.size xorimm, .-xorimm
/* end function xorimm */

.section .note.GNU-stack,"",@progbits
