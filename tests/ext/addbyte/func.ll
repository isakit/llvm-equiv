; Extensions, narrow parameters, and truncations.

define signext i32 @addbyte(i32 signext %a, i8 signext %b) {
  %bw = sext i8 %b to i32
  %r = add i32 %a, %bw
  ret i32 %r
}
