.text
.balign 16
.globl minus1
minus1:
	endbr64
	movq $-1, %rax
	ret
.type minus1, @function
.size minus1, .-minus1
/* end function minus1 */

.section .note.GNU-stack,"",@progbits
