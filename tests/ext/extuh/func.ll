; Extensions, narrow parameters, and truncations.

define signext i32 @extuh(i32 signext %a) {
  %h = trunc i32 %a to i16
  %r = zext i16 %h to i32
  ret i32 %r
}
