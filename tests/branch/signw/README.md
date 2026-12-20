# signw

| | |
|---|---|
| Function | `signw` |
| Category | [branch](..) |
| Result | equivalent ([result.txt](result.txt)) |
| QBE IL | [func.ssa](func.ssa) |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 11 | 12 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (225 KB) |
| AArch64 | 14 | 15 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (226 KB) |
| RV64 | 19 | 20 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (358 KB) |

## QBE IL

```
# Conditional branches and phis.

export function w $signw(w %x) {
@start
	%p =w csgtw %x, 0
	jnz %p, @pos, @notpos
@pos
	ret 1
@notpos
	%z =w ceqw %x, 0
	jnz %z, @zero, @negative
@zero
	ret 0
@negative
	ret -1
}
```

## x86-64

```
0x00  f30f1efa    endbr64
0x04  83ff00      cmpl   $0x0, %edi
0x07  7f13        jg     0x1c
0x09  83ff00      cmpl   $0x0, %edi
0x0c  7407        je     0x15
0x0e  b8ffffffff  movl   $0xffffffff, %eax # imm = 0xFFFFFFFF
0x13  eb0c        jmp    0x21
0x15  b800000000  movl   $0x0, %eax
0x1a  eb05        jmp    0x21
0x1c  b801000000  movl   $0x1, %eax
0x21  c3          retq
```

## AArch64

```
0x00  d503245f  bti    c
0x04  a9bf7bfd  stp    x29, x30, [sp, #-0x10]!
0x08  910003fd  mov    x29, sp
0x0c  7100001f  cmp    w0, #0x0
0x10  540000ec  b.gt   0x2c
0x14  7100001f  cmp    w0, #0x0
0x18  54000060  b.eq   0x24
0x1c  12800000  mov    w0, #-0x1 // =-1
0x20  14000004  b      0x30
0x24  52800000  mov    w0, #0x0 // =0
0x28  14000002  b      0x30
0x2c  52800020  mov    w0, #0x1 // =1
0x30  a8c17bfd  ldp    x29, x30, [sp], #0x10
0x34  d65f03c0  ret
```

## RV64

```
0x00  fe813823  sd     s0, -0x10(sp)
0x04  fe113c23  sd     ra, -0x8(sp)
0x08  ff010413  addi   s0, sp, -0x10
0x0c  1141      addi   sp, sp, -0x10
0x0e  4281      li     t0, 0x0
0x10  00a2a2b3  slt    t0, t0, a0
0x14  00029c63  bnez   t0, 0x2c
0x18  00054293  xori   t0, a0, 0x0
0x1c  0012b293  seqz   t0, t0
0x20  00029463  bnez   t0, 0x28
0x24  557d      li     a0, -0x1
0x26  a021      j      0x2e
0x28  4501      li     a0, 0x0
0x2a  a011      j      0x2e
0x2c  4505      li     a0, 0x1
0x2e  01040113  addi   sp, s0, 0x10
0x32  00843083  ld     ra, 0x8(s0)
0x36  6000      ld     s0, 0x0(s0)
0x38  8082      ret
```

## Goal

```smt2
; The goal of w $signw(w %x).
;
; Each target starts at signw loaded at #x0000000000010000, with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const x (_ BitVec 32))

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
; The parameter %x is in rdi.
(assert (= ((_ extract 31 0) (select x86_64.s0.GPR #b00111)) x))

; The entry state of aarch64.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The stack pointer is SP_EL0.
(assert (= aarch64.s0.SP_EL0 #x00000000007ff000))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))
; The parameter %x is in x0.
(assert (= ((_ extract 31 0) (select aarch64.s0.R #b00000)) x))

; The entry state of riscv64.
(assert (= riscv64.program.base #x0000000000010000))
(assert (= riscv64.s0.PC riscv64.program.base))
; The stack pointer is sp.
(assert (= riscv64.s0.x2 #x00000000007ff000))
; The return address is in ra.
(assert (= riscv64.s0.x1 #x0000000000040000))
; The parameter %x is in a0, sign extended.
(assert (= riscv64.s0.x10 ((_ sign_extend 32) x)))

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A 32-bit result of RV64 is sign extended.
(assert (not (and
  (= x86_64.outcome12 x86_64.Outcome.Undecoded)
  (= x86_64.s12.RIP #x0000000000040000)
  (= aarch64.outcome15 aarch64.Outcome.Undecoded)
  (= aarch64.s15.PC #x0000000000040000)
  (= riscv64.outcome20 riscv64.Outcome.Undecoded)
  (= riscv64.s20.PC #x0000000000040000)
  (= ((_ extract 31 0) (select x86_64.s12.GPR #b00000)) ((_ extract 31 0) (select aarch64.s15.R #b00000)))
  (= ((_ extract 31 0) (select x86_64.s12.GPR #b00000)) ((_ extract 31 0) riscv64.s20.x10))
  (= riscv64.s20.x10 ((_ sign_extend 32) ((_ extract 31 0) riscv64.s20.x10)))
)))
(check-sat)
(get-value (x x86_64.outcome12 x86_64.s12.RIP aarch64.outcome15 aarch64.s15.PC riscv64.outcome20 riscv64.s20.PC (select x86_64.s12.GPR #b00000) (select aarch64.s15.R #b00000) riscv64.s20.x10))
```

## Result

```
unsat
```
