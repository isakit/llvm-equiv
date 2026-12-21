; Signed and unsigned comparisons of 32-bit and 64-bit integers.

define signext i32 @csgel(i64 %a, i64 %b) {
  %c = icmp sge i64 %a, %b
  %r = zext i1 %c to i32
  ret i32 %r
}
