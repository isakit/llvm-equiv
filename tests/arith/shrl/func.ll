; Integer arithmetic on 32-bit and 64-bit integers. Shift amounts are masked
; to the width of the shift, so that the result is taken modulo the width.

define i64 @shrl(i64 %a, i32 signext %n) {
  %n64 = zext i32 %n to i64
  %m = and i64 %n64, 63
  %r = lshr i64 %a, %m
  ret i64 %r
}
