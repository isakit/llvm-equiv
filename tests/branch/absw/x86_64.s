.text
.balign 16
.globl absw
absw:
	endbr64
	cmpl $0, %edi
	jl .Lbb2
	movl %edi, %eax
	jmp .Lbb3
.Lbb2:
	movl $0, %eax
	subl %edi, %eax
.Lbb3:
	ret
.type absw, @function
.size absw, .-absw
/* end function absw */

.section .note.GNU-stack,"",@progbits
