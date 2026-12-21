; Signed and unsigned comparisons of 32-bit and 64-bit integers.

define signext i32 @csltw(i32 signext %a, i32 signext %b) {
  %c = icmp slt i32 %a, %b
  %r = zext i1 %c to i32
  ret i32 %r
}
