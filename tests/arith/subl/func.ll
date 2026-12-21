; Integer arithmetic on 32-bit and 64-bit integers. Shift amounts are taken
; modulo the width of the shift.

define i64 @subl(i64 %a, i64 %b) {
  %r = sub i64 %a, %b
  ret i64 %r
}
