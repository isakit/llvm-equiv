; Constants at the boundaries of the immediate forms of each target.

define i64 @andmask(i64 %a) {
  %r = and i64 %a, 1095216660735
  ret i64 %r
}
