; Extensions, narrow parameters, and truncations.

define i64 @widen(i32 signext %a, i32 signext %b) {
  %s = add i32 %a, %b
  %r = sext i32 %s to i64
  ret i64 %r
}
