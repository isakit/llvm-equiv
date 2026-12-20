# jnzlong

| | |
|---|---|
| Function | `jnzlong` |
| Category | [branch](..) |
| Result | equivalent ([result.txt](result.txt)) |
| QBE IL | [func.ssa](func.ssa) |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 7 | 8 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (115 KB) |
| AArch64 | 10 | 11 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (140 KB) |
| RV64 | 13 | 14 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (203 KB) |

## QBE IL

```
# Conditional branches and phis.

export function w $jnzlong(l %a) {
@start
	jnz %a, @t, @f
@t
	ret 1
@f
	ret 0
}
```

## x86-64

```
0x00  f30f1efa    endbr64
0x04  83ff00      cmpl   $0x0, %edi
0x07  7507        jne    0x10
0x09  b800000000  movl   $0x0, %eax
0x0e  eb05        jmp    0x15
0x10  b801000000  movl   $0x1, %eax
0x15  c3          retq
```

## AArch64

```
0x00  d503245f  bti    c
0x04  a9bf7bfd  stp    x29, x30, [sp, #-0x10]!
0x08  910003fd  mov    x29, sp
0x0c  7100001f  cmp    w0, #0x0
0x10  54000061  b.ne   0x1c
0x14  52800000  mov    w0, #0x0 // =0
0x18  14000002  b      0x20
0x1c  52800020  mov    w0, #0x1 // =1
0x20  a8c17bfd  ldp    x29, x30, [sp], #0x10
0x24  d65f03c0  ret
```

## RV64

```
0x00  fe813823  sd     s0, -0x10(sp)
0x04  fe113c23  sd     ra, -0x8(sp)
0x08  ff010413  addi   s0, sp, -0x10
0x0c  1141      addi   sp, sp, -0x10
0x0e  0005029b  sext.w t0, a0
0x12  00029463  bnez   t0, 0x1a
0x16  4501      li     a0, 0x0
0x18  a011      j      0x1c
0x1a  4505      li     a0, 0x1
0x1c  01040113  addi   sp, s0, 0x10
0x20  00843083  ld     ra, 0x8(s0)
0x24  6000      ld     s0, 0x0(s0)
0x26  8082      ret
```

## Goal

```smt2
; The goal of w $jnzlong(l %a).
;
; Each target starts at jnzlong loaded at #x0000000000010000, with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const a (_ BitVec 64))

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
(assert (= (select x86_64.s0.GPR #b00111) a))

; The entry state of aarch64.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The stack pointer is SP_EL0.
(assert (= aarch64.s0.SP_EL0 #x00000000007ff000))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))
; The parameter %a is in x0.
(assert (= (select aarch64.s0.R #b00000) a))

; The entry state of riscv64.
(assert (= riscv64.program.base #x0000000000010000))
(assert (= riscv64.s0.PC riscv64.program.base))
; The stack pointer is sp.
(assert (= riscv64.s0.x2 #x00000000007ff000))
; The return address is in ra.
(assert (= riscv64.s0.x1 #x0000000000040000))
; The parameter %a is in a0.
(assert (= riscv64.s0.x10 a))

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A 32-bit result of RV64 is sign extended.
(assert (not (and
  (= x86_64.outcome8 x86_64.Outcome.Undecoded)
  (= x86_64.s8.RIP #x0000000000040000)
  (= aarch64.outcome11 aarch64.Outcome.Undecoded)
  (= aarch64.s11.PC #x0000000000040000)
  (= riscv64.outcome14 riscv64.Outcome.Undecoded)
  (= riscv64.s14.PC #x0000000000040000)
  (= ((_ extract 31 0) (select x86_64.s8.GPR #b00000)) ((_ extract 31 0) (select aarch64.s11.R #b00000)))
  (= ((_ extract 31 0) (select x86_64.s8.GPR #b00000)) ((_ extract 31 0) riscv64.s14.x10))
  (= riscv64.s14.x10 ((_ sign_extend 32) ((_ extract 31 0) riscv64.s14.x10)))
)))
(check-sat)
(get-value (a x86_64.outcome8 x86_64.s8.RIP aarch64.outcome11 aarch64.s11.PC riscv64.outcome14 riscv64.s14.PC (select x86_64.s8.GPR #b00000) (select aarch64.s11.R #b00000) riscv64.s14.x10))
```

## Result

```
unsat
```
