; Extensions, narrow parameters, and truncations.

define signext i32 @extsb(i32 signext %a) {
  %b = trunc i32 %a to i8
  %r = sext i8 %b to i32
  ret i32 %r
}
