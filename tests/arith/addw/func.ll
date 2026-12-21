; Integer arithmetic on 32-bit and 64-bit integers. Shift amounts are taken
; modulo the width of the shift.

define signext i32 @addw(i32 signext %a, i32 signext %b) {
  %r = add i32 %a, %b
  ret i32 %r
}
