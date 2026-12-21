; Extensions, narrow parameters, and truncations.

define signext i32 @adduhalf(i32 signext %a, i16 zeroext %b) {
  %bw = zext i16 %b to i32
  %r = add i32 %a, %bw
  ret i32 %r
}
