; Constants at the boundaries of the immediate forms of each target.

define signext i32 @xorimm(i32 signext %a) {
  %r = xor i32 %a, 21845
  ret i32 %r
}
