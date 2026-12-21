; Conditional branches and phis.

define signext i32 @signw(i32 signext %x) {
start:
  %p = icmp sgt i32 %x, 0
  br i1 %p, label %pos, label %notpos
pos:
  ret i32 1
notpos:
  %z = icmp eq i32 %x, 0
  br i1 %z, label %zero, label %negative
zero:
  ret i32 0
negative:
  ret i32 -1
}
