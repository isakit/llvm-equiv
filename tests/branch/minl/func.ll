; Conditional branches and phis.

define i64 @minl(i64 %a, i64 %b) {
start:
  %c = icmp slt i64 %a, %b
  br i1 %c, label %first, label %second
first:
  br label %done
second:
  br label %done
done:
  %r = phi i64 [ %a, %first ], [ %b, %second ]
  ret i64 %r
}
