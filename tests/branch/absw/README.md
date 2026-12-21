# absw

| | |
|---|---|
| Function | `absw` |
| Category | [branch](..) |
| Result | equivalent ([result.txt](result.txt)) |
| LLVM IR | [func.ll](func.ll) |
| Compiler | llc 19.1.7 |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 6 | 7 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (94 KB) |
| AArch64 | 3 | 4 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (14 KB) |
| RV64 | 4 | 5 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (11 KB) |

## LLVM IR

```llvm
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
```

## x86-64

```
0x10000  89f8  movl   %edi, %eax
0x10002  85ff  testl  %edi, %edi
0x10004  7801  js     0x10007
0x10006  c3    retq
0x10007  f7d8  negl   %eax
0x10009  c3    retq
```

## AArch64

```
0x10000  7100001f  cmp    w0, #0x0
0x10004  5a805400  cneg   w0, w0, mi
0x10008  d65f03c0  ret
```

## RV64

```
0x10000  00054363  bltz   a0, 0x10006
0x10004  8082      ret
0x10006  40a0053b  negw   a0, a0
0x1000a  8082      ret
```

## Goal

```smt2
; The goal of i32 signext @absw(i32 signext %x).
;
; Each target starts at absw with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const x (_ BitVec 32))
(declare-const riscv64.free.x2 (_ BitVec 64))

; The entry state of x86_64.
; absw is linked at #x0000000000010000.
(assert (= x86_64.program.base #x0000000000010000))
(assert (= x86_64.s0.RIP x86_64.program.base))
; The stack pointer rsp points to the return address.
(assert (= (select x86_64.s0.GPR #b00100) #x00000000007feff8))
(assert (= (concat
    (select x86_64.e0 #x00000000007fefff)
    (select x86_64.e0 #x00000000007feffe)
    (select x86_64.e0 #x00000000007feffd)
    (select x86_64.e0 #x00000000007feffc)
    (select x86_64.e0 #x00000000007feffb)
    (select x86_64.e0 #x00000000007feffa)
    (select x86_64.e0 #x00000000007feff9)
    (select x86_64.e0 #x00000000007feff8))
  #x0000000000040000))
; The trap and alignment check flags are clear.
(assert (= ((_ extract 8 8) x86_64.s0.RFLAGS) #b0))
(assert (= ((_ extract 18 18) x86_64.s0.RFLAGS) #b0))
(assert (= x86_64.s0.Repeat_String_Operation #b0))
(assert (= x86_64.s0.MSRLIST__In_Process #b0))
; The parameter %x is in rdi.
(assert (= ((_ extract 31 0) (select x86_64.s0.GPR #b00111)) x))

; The entry state of aarch64.
; absw is linked at #x0000000000010000.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))
; The parameter %x is in x0.
(assert (= ((_ extract 31 0) (select aarch64.s0.R #b00000)) x))

; The entry state of riscv64.
; absw is linked at #x0000000000010000.
(assert (= riscv64.program.base #x0000000000010000))
(assert (= riscv64.s0.PC riscv64.program.base))
; The stack pointer is sp.
(assert (= riscv64.free.x2 #x00000000007ff000))
; The return address is in ra.
(assert (= riscv64.s0.x1 #x0000000000040000))
; The parameter %x is in a0, sign extended to 64 bits.
(assert (= riscv64.s0.x10 ((_ sign_extend 32) x)))

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A result with an extension attribute is extended as the
; target extends it.
(assert (not (and
  (= x86_64.outcome7 x86_64.Outcome.Undecoded)
  (= x86_64.s7.RIP #x0000000000040000)
  (= aarch64.outcome4 aarch64.Outcome.Undecoded)
  (= aarch64.s4.PC #x0000000000040000)
  (= riscv64.outcome5 riscv64.Outcome.Undecoded)
  (= riscv64.s5.PC #x0000000000040000)
  (= ((_ extract 31 0) (select x86_64.s7.GPR #b00000)) ((_ extract 31 0) (select aarch64.s4.R #b00000)))
  (= ((_ extract 31 0) (select x86_64.s7.GPR #b00000)) ((_ extract 31 0) riscv64.s5.x10))
  (= riscv64.s5.x10 ((_ sign_extend 32) ((_ extract 31 0) riscv64.s5.x10)))
)))
(check-sat)
(get-value (x x86_64.outcome7 x86_64.s7.RIP aarch64.outcome4 aarch64.s4.PC riscv64.outcome5 riscv64.s5.PC (select x86_64.s7.GPR #b00000) (select aarch64.s4.R #b00000) riscv64.s5.x10))
```

## Result

```
unsat
```
