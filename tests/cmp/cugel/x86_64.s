.text
.balign 16
.globl cugel
cugel:
	endbr64
	cmpq %rsi, %rdi
	setae %al
	movzbl %al, %eax
	ret
.type cugel, @function
.size cugel, .-cugel
/* end function cugel */

.section .note.GNU-stack,"",@progbits
