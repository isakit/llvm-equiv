; Conditional branches and phis.

define signext i32 @absw(i32 signext %x) {
start:
  %neg = icmp slt i32 %x, 0
  br i1 %neg, label %n, label %p
n:
  %y = sub i32 0, %x
  ret i32 %y
p:
  ret i32 %x
}
