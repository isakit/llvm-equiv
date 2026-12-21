# csgel

| | |
|---|---|
| Function | `csgel` |
| Category | [cmp](..) |
| Result | equivalent ([result.txt](result.txt)) |
| LLVM IR | [func.ll](func.ll) |
| Compiler | llc 19.1.7 |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 4 | 5 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (56 KB) |
| AArch64 | 3 | 4 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (16 KB) |
| RV64 | 3 | 4 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (7 KB) |

## LLVM IR

```llvm
; Signed and unsigned comparisons of 32-bit and 64-bit integers.

define signext i32 @csgel(i64 %a, i64 %b) {
  %c = icmp sge i64 %a, %b
  %r = zext i1 %c to i32
  ret i32 %r
}
```

## x86-64

```
0x10000  31c0    xorl   %eax, %eax
0x10002  4839f7  cmpq   %rsi, %rdi
0x10005  0f9dc0  setge  %al
0x10008  c3      retq
```

## AArch64

```
0x10000  eb01001f  cmp    x0, x1
0x10004  1a9fb7e0  cset   w0, ge
0x10008  d65f03c0  ret
```

## RV64

```
0x10000  00b52533  slt    a0, a0, a1
0x10004  00154513  xori   a0, a0, 0x1
0x10008  8082      ret
```

## Goal

```smt2
; The goal of i32 signext @csgel(i64 %a, i64 %b).
;
; Each target starts at csgel with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const a (_ BitVec 64))
(declare-const b (_ BitVec 64))
(declare-const riscv64.free.x2 (_ BitVec 64))

; The entry state of x86_64.
; csgel is linked at #x0000000000010000.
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

; The entry state of aarch64.
; csgel is linked at #x0000000000010000.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))
; The parameter %a is in x0.
(assert (= (select aarch64.s0.R #b00000) a))
; The parameter %b is in x1.
(assert (= (select aarch64.s0.R #b00001) b))

; The entry state of riscv64.
; csgel is linked at #x0000000000010000.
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

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A result with an extension attribute is extended as the
; target extends it.
(assert (not (and
  (= x86_64.outcome5 x86_64.Outcome.Undecoded)
  (= x86_64.s5.RIP #x0000000000040000)
  (= aarch64.outcome4 aarch64.Outcome.Undecoded)
  (= aarch64.s4.PC #x0000000000040000)
  (= riscv64.outcome4 riscv64.Outcome.Undecoded)
  (= riscv64.s4.PC #x0000000000040000)
  (= ((_ extract 31 0) (select x86_64.s5.GPR #b00000)) ((_ extract 31 0) (select aarch64.s4.R #b00000)))
  (= ((_ extract 31 0) (select x86_64.s5.GPR #b00000)) ((_ extract 31 0) riscv64.s4.x10))
  (= riscv64.s4.x10 ((_ sign_extend 32) ((_ extract 31 0) riscv64.s4.x10)))
)))
(check-sat)
(get-value (a b x86_64.outcome5 x86_64.s5.RIP aarch64.outcome4 aarch64.s4.PC riscv64.outcome4 riscv64.s4.PC (select x86_64.s5.GPR #b00000) (select aarch64.s4.R #b00000) riscv64.s4.x10))
```

## Result

```
unsat
```
