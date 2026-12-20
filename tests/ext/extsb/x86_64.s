.text
.balign 16
.globl extsb
extsb:
	endbr64
	movsbl %dil, %eax
	ret
.type extsb, @function
.size extsb, .-extsb
/* end function extsb */

.section .note.GNU-stack,"",@progbits
