; Integer arithmetic on 32-bit and 64-bit integers. Shift amounts are masked
; to the width of the shift, so that the result is taken modulo the width.

define signext i32 @mulw(i32 signext %a, i32 signext %b) {
  %r = mul i32 %a, %b
  ret i32 %r
}
