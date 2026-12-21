; Conditional branches and phis.

define signext i32 @jnzlong(i64 %a) {
start:
  %c = icmp ne i64 %a, 0
  br i1 %c, label %t, label %f
t:
  ret i32 1
f:
  ret i32 0
}
