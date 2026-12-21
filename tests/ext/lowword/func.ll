; Extensions, narrow parameters, and truncations.

define signext i32 @lowword(i64 %a, i32 signext %b) {
  %aw = trunc i64 %a to i32
  %r = add i32 %aw, %b
  ret i32 %r
}
