# sarw

| | |
|---|---|
| Function | `sarw` |
| Category | [arith](..) |
| Result | equivalent ([result.txt](result.txt)) |
| QBE IL | [func.ssa](func.ssa) |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 5 | 6 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (76 KB) |
| AArch64 | 6 | 7 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (68 KB) |
| RV64 | 9 | 10 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (123 KB) |

## QBE IL

```
# Integer arithmetic on words and longs. Shift amounts are taken modulo the
# width of the result.

export function w $sarw(w %a, w %n) {
@start
	%r =w sar %a, %n
	ret %r
}
```

## x86-64

```
0x00  f30f1efa  endbr64
0x04  89f1      movl   %esi, %ecx
0x06  89f8      movl   %edi, %eax
0x08  d3f8      sarl   %cl, %eax
0x0a  c3        retq
```

## AArch64

```
0x00  d503245f  bti    c
0x04  a9bf7bfd  stp    x29, x30, [sp, #-0x10]!
0x08  910003fd  mov    x29, sp
0x0c  1ac12800  asr    w0, w0, w1
0x10  a8c17bfd  ldp    x29, x30, [sp], #0x10
0x14  d65f03c0  ret
```

## RV64

```
0x00  fe813823  sd     s0, -0x10(sp)
0x04  fe113c23  sd     ra, -0x8(sp)
0x08  ff010413  addi   s0, sp, -0x10
0x0c  1141      addi   sp, sp, -0x10
0x0e  40b5553b  sraw   a0, a0, a1
0x12  01040113  addi   sp, s0, 0x10
0x16  00843083  ld     ra, 0x8(s0)
0x1a  6000      ld     s0, 0x0(s0)
0x1c  8082      ret
```

## Goal

```smt2
; The goal of w $sarw(w %a, w %n).
;
; Each target starts at sarw loaded at #x0000000000010000, with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const a (_ BitVec 32))
(declare-const n (_ BitVec 32))

; The entry state of x86_64.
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
(assert (= ((_ extract 31 0) (select x86_64.s0.GPR #b00111)) a))
; The parameter %n is in rsi.
(assert (= ((_ extract 31 0) (select x86_64.s0.GPR #b00110)) n))

; The entry state of aarch64.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The stack pointer is SP_EL0.
(assert (= aarch64.s0.SP_EL0 #x00000000007ff000))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))
; The parameter %a is in x0.
(assert (= ((_ extract 31 0) (select aarch64.s0.R #b00000)) a))
; The parameter %n is in x1.
(assert (= ((_ extract 31 0) (select aarch64.s0.R #b00001)) n))

; The entry state of riscv64.
(assert (= riscv64.program.base #x0000000000010000))
(assert (= riscv64.s0.PC riscv64.program.base))
; The stack pointer is sp.
(assert (= riscv64.s0.x2 #x00000000007ff000))
; The return address is in ra.
(assert (= riscv64.s0.x1 #x0000000000040000))
; The parameter %a is in a0, sign extended.
(assert (= riscv64.s0.x10 ((_ sign_extend 32) a)))
; The parameter %n is in a1, sign extended.
(assert (= riscv64.s0.x11 ((_ sign_extend 32) n)))

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A 32-bit result of RV64 is sign extended.
(assert (not (and
  (= x86_64.outcome6 x86_64.Outcome.Undecoded)
  (= x86_64.s6.RIP #x0000000000040000)
  (= aarch64.outcome7 aarch64.Outcome.Undecoded)
  (= aarch64.s7.PC #x0000000000040000)
  (= riscv64.outcome10 riscv64.Outcome.Undecoded)
  (= riscv64.s10.PC #x0000000000040000)
  (= ((_ extract 31 0) (select x86_64.s6.GPR #b00000)) ((_ extract 31 0) (select aarch64.s7.R #b00000)))
  (= ((_ extract 31 0) (select x86_64.s6.GPR #b00000)) ((_ extract 31 0) riscv64.s10.x10))
  (= riscv64.s10.x10 ((_ sign_extend 32) ((_ extract 31 0) riscv64.s10.x10)))
)))
(check-sat)
(get-value (a n x86_64.outcome6 x86_64.s6.RIP aarch64.outcome7 aarch64.s7.PC riscv64.outcome10 riscv64.s10.PC (select x86_64.s6.GPR #b00000) (select aarch64.s7.R #b00000) riscv64.s10.x10))
```

## Result

```
unsat
```
