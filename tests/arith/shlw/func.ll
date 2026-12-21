; Integer arithmetic on 32-bit and 64-bit integers. Shift amounts are taken
; modulo the width of the shift.

define signext i32 @shlw(i32 signext %a, i32 signext %n) {
  %m = and i32 %n, 31
  %r = shl i32 %a, %m
  ret i32 %r
}
