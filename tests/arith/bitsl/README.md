# bitsl

| | |
|---|---|
| Function | `bitsl` |
| Category | [arith](..) |
| Result | equivalent ([result.txt](result.txt)) |
| LLVM IR | [func.ll](func.ll) |
| Compiler | llc 19.1.7 |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 5 | 6 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (77 KB) |
| AArch64 | 4 | 5 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (15 KB) |
| RV64 | 4 | 5 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (11 KB) |

## LLVM IR

```llvm
; Integer arithmetic on 32-bit and 64-bit integers. Shift amounts are masked
; to the width of the shift, so that the result is taken modulo the width.

define i64 @bitsl(i64 %a, i64 %b, i64 %c) {
  %x = and i64 %a, %b
  %y = or i64 %x, %c
  %r = xor i64 %y, %a
  ret i64 %r
}
```

## x86-64

```
0x10000  4889f0  movq   %rsi, %rax
0x10003  4821f8  andq   %rdi, %rax
0x10006  4809d0  orq    %rdx, %rax
0x10009  4831f8  xorq   %rdi, %rax
0x1000c  c3      retq
```

## AArch64

```
0x10000  8a010008  and    x8, x0, x1
0x10004  aa020108  orr    x8, x8, x2
0x10008  ca000100  eor    x0, x8, x0
0x1000c  d65f03c0  ret
```

## RV64

```
0x10000  8de9  and    a1, a1, a0
0x10002  8dd1  or     a1, a1, a2
0x10004  8d2d  xor    a0, a0, a1
0x10006  8082  ret
```

## Goal

```smt2
; The goal of i64 @bitsl(i64 %a, i64 %b, i64 %c).
;
; Each target starts at bitsl with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const a (_ BitVec 64))
(declare-const b (_ BitVec 64))
(declare-const c (_ BitVec 64))
(declare-const riscv64.free.x2 (_ BitVec 64))

; The entry state of x86_64.
; bitsl is linked at #x0000000000010000.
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
; The parameter %a is in rdi.
(assert (= (select x86_64.s0.GPR #b00111) a))
; The parameter %b is in rsi.
(assert (= (select x86_64.s0.GPR #b00110) b))
; The parameter %c is in rdx.
(assert (= (select x86_64.s0.GPR #b00010) c))

; The entry state of aarch64.
; bitsl is linked at #x0000000000010000.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))
; The parameter %a is in x0.
(assert (= (select aarch64.s0.R #b00000) a))
; The parameter %b is in x1.
(assert (= (select aarch64.s0.R #b00001) b))
; The parameter %c is in x2.
(assert (= (select aarch64.s0.R #b00010) c))

; The entry state of riscv64.
; bitsl is linked at #x0000000000010000.
(assert (= riscv64.program.base #x0000000000010000))
(assert (= riscv64.s0.PC riscv64.program.base))
; The stack pointer is sp.
(assert (= riscv64.free.x2 #x00000000007ff000))
; The return address is in ra.
(assert (= riscv64.s0.x1 #x0000000000040000))
; The parameter %a is in a0.
(assert (= riscv64.s0.x10 a))
; The parameter %b is in a1.
(assert (= riscv64.s0.x11 b))
; The parameter %c is in a2.
(assert (= riscv64.s0.x12 c))

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A result with an extension attribute is extended as the
; target extends it.
(assert (not (and
  (= x86_64.outcome6 x86_64.Outcome.Undecoded)
  (= x86_64.s6.RIP #x0000000000040000)
  (= aarch64.outcome5 aarch64.Outcome.Undecoded)
  (= aarch64.s5.PC #x0000000000040000)
  (= riscv64.outcome5 riscv64.Outcome.Undecoded)
  (= riscv64.s5.PC #x0000000000040000)
  (= (select x86_64.s6.GPR #b00000) (select aarch64.s5.R #b00000))
  (= (select x86_64.s6.GPR #b00000) riscv64.s5.x10)
)))
(check-sat)
(get-value (a b c x86_64.outcome6 x86_64.s6.RIP aarch64.outcome5 aarch64.s5.PC riscv64.outcome5 riscv64.s5.PC (select x86_64.s6.GPR #b00000) (select aarch64.s5.R #b00000) riscv64.s5.x10))
```

## Result

```
unsat
```
