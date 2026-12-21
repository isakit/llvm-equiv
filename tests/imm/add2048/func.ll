; Constants at the boundaries of the immediate forms of each target.

define i64 @add2048(i64 %a) {
  %r = add i64 %a, 2048
  ret i64 %r
}
