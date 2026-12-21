; Extensions, narrow parameters, and truncations.

define i64 @extsw(i32 signext %a) {
  %r = sext i32 %a to i64
  ret i64 %r
}
