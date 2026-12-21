; Conditional branches and phis.

define i64 @umaxl(i64 %a, i64 %b) {
start:
  %c = icmp ugt i64 %a, %b
  br i1 %c, label %first, label %second
first:
  ret i64 %a
second:
  ret i64 %b
}
