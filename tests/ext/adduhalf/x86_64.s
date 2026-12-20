.text
.balign 16
.globl adduhalf
adduhalf:
	endbr64
	movzwl %si, %eax
	addl %edi, %eax
	ret
.type adduhalf, @function
.size adduhalf, .-adduhalf
/* end function adduhalf */

.section .note.GNU-stack,"",@progbits
