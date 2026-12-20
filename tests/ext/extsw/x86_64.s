.text
.balign 16
.globl extsw
extsw:
	endbr64
	movslq %edi, %rax
	ret
.type extsw, @function
.size extsw, .-extsw
/* end function extsw */

.section .note.GNU-stack,"",@progbits
