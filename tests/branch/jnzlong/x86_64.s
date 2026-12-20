.text
.balign 16
.globl jnzlong
jnzlong:
	endbr64
	cmpl $0, %edi
	jnz .Lbb2
	movl $0, %eax
	jmp .Lbb3
.Lbb2:
	movl $1, %eax
.Lbb3:
	ret
.type jnzlong, @function
.size jnzlong, .-jnzlong
/* end function jnzlong */

.section .note.GNU-stack,"",@progbits
