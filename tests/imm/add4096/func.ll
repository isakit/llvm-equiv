; Constants at the boundaries of the immediate forms of each target.

define signext i32 @add4096(i32 signext %a) {
  %r = add i32 %a, 4096
  ret i32 %r
}
