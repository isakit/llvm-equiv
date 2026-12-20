.text
.balign 16
.globl signw
signw:
	endbr64
	cmpl $0, %edi
	jg .Lbb4
	cmpl $0, %edi
	jz .Lbb3
	movl $-1, %eax
	jmp .Lbb5
.Lbb3:
	movl $0, %eax
	jmp .Lbb5
.Lbb4:
	movl $1, %eax
.Lbb5:
	ret
.type signw, @function
.size signw, .-signw
/* end function signw */

.section .note.GNU-stack,"",@progbits
