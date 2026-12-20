# umaxl

| | |
|---|---|
| Function | `umaxl` |
| Category | [branch](..) |
| Result | equivalent ([result.txt](result.txt)) |
| QBE IL | [func.ssa](func.ssa) |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 7 | 8 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (116 KB) |
| AArch64 | 8 | 9 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (111 KB) |
| RV64 | 12 | 13 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (186 KB) |

## QBE IL

```
# Conditional branches and phis.

export function l $umaxl(l %a, l %b) {
@start
	%c =w cugtl %a, %b
	jnz %c, @a, @b
@a
	ret %a
@b
	ret %b
}
```

## x86-64

```
0x00  f30f1efa  endbr64
0x04  4889f1    movq   %rsi, %rcx
0x07  4889f8    movq   %rdi, %rax
0x0a  4839c8    cmpq   %rcx, %rax
0x0d  7703      ja     0x12
0x0f  4889c8    movq   %rcx, %rax
0x12  c3        retq
```

## AArch64

```
0x00  d503245f  bti    c
0x04  a9bf7bfd  stp    x29, x30, [sp, #-0x10]!
0x08  910003fd  mov    x29, sp
0x0c  eb01001f  cmp    x0, x1
0x10  54000048  b.hi   0x18
0x14  aa0103e0  mov    x0, x1
0x18  a8c17bfd  ldp    x29, x30, [sp], #0x10
0x1c  d65f03c0  ret
```

## RV64

```
0x00  fe813823  sd     s0, -0x10(sp)
0x04  fe113c23  sd     ra, -0x8(sp)
0x08  ff010413  addi   s0, sp, -0x10
0x0c  1141      addi   sp, sp, -0x10
0x0e  82ae      mv     t0, a1
0x10  00a2b333  sltu   t1, t0, a0
0x14  00031363  bnez   t1, 0x1a
0x18  8516      mv     a0, t0
0x1a  01040113  addi   sp, s0, 0x10
0x1e  00843083  ld     ra, 0x8(s0)
0x22  6000      ld     s0, 0x0(s0)
0x24  8082      ret
```

## Goal

```smt2
; The goal of l $umaxl(l %a, l %b).
;
; Each target starts at umaxl loaded at #x0000000000010000, with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const a (_ BitVec 64))
(declare-const b (_ BitVec 64))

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
; The parameter %b is in rsi.
(assert (= (select x86_64.s0.GPR #b00110) b))

; The entry state of aarch64.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The stack pointer is SP_EL0.
(assert (= aarch64.s0.SP_EL0 #x00000000007ff000))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))
; The parameter %a is in x0.
(assert (= (select aarch64.s0.R #b00000) a))
; The parameter %b is in x1.
(assert (= (select aarch64.s0.R #b00001) b))

; The entry state of riscv64.
(assert (= riscv64.program.base #x0000000000010000))
(assert (= riscv64.s0.PC riscv64.program.base))
; The stack pointer is sp.
(assert (= riscv64.s0.x2 #x00000000007ff000))
; The return address is in ra.
(assert (= riscv64.s0.x1 #x0000000000040000))
; The parameter %a is in a0.
(assert (= riscv64.s0.x10 a))
; The parameter %b is in a1.
(assert (= riscv64.s0.x11 b))

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A 32-bit result of RV64 is sign extended.
(assert (not (and
  (= x86_64.outcome8 x86_64.Outcome.Undecoded)
  (= x86_64.s8.RIP #x0000000000040000)
  (= aarch64.outcome9 aarch64.Outcome.Undecoded)
  (= aarch64.s9.PC #x0000000000040000)
  (= riscv64.outcome13 riscv64.Outcome.Undecoded)
  (= riscv64.s13.PC #x0000000000040000)
  (= (select x86_64.s8.GPR #b00000) (select aarch64.s9.R #b00000))
  (= (select x86_64.s8.GPR #b00000) riscv64.s13.x10)
)))
(check-sat)
(get-value (a b x86_64.outcome8 x86_64.s8.RIP aarch64.outcome9 aarch64.s9.PC riscv64.outcome13 riscv64.s13.PC (select x86_64.s8.GPR #b00000) (select aarch64.s9.R #b00000) riscv64.s13.x10))
```

## Result

```
unsat
```
