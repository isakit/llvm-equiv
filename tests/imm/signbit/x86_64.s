.text
.balign 16
.globl signbit
signbit:
	endbr64
	movl $2147483648, %eax
	ret
.type signbit, @function
.size signbit, .-signbit
/* end function signbit */

.section .note.GNU-stack,"",@progbits
