; Integer arithmetic on 32-bit and 64-bit integers. Shift amounts are taken
; modulo the width of the shift.

define i64 @negl(i64 %a) {
  %r = sub i64 0, %a
  ret i64 %r
}
