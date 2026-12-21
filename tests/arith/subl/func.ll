; Integer arithmetic on 32-bit and 64-bit integers. Shift amounts are masked
; to the width of the shift, so that the result is taken modulo the width.

define i64 @subl(i64 %a, i64 %b) {
  %r = sub i64 %a, %b
  ret i64 %r
}
