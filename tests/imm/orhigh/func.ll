; Constants at the boundaries of the immediate forms of each target.

define i64 @orhigh(i64 %a) {
  %r = or i64 %a, 4294967296
  ret i64 %r
}
