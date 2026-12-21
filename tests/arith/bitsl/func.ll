; Integer arithmetic on 32-bit and 64-bit integers. Shift amounts are masked
; to the width of the shift, so that the result is taken modulo the width.

define i64 @bitsl(i64 %a, i64 %b, i64 %c) {
  %x = and i64 %a, %b
  %y = or i64 %x, %c
  %r = xor i64 %y, %a
  ret i64 %r
}
