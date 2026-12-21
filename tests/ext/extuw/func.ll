; Extensions, narrow parameters, and truncations.

define i64 @extuw(i32 signext %a) {
  %r = zext i32 %a to i64
  ret i64 %r
}
