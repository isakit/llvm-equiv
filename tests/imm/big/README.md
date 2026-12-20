# big

| | |
|---|---|
| Function | `big` |
| Category | [imm](..) |
| Result | equivalent ([result.txt](result.txt)) |
| QBE IL | [func.ssa](func.ssa) |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 3 | 4 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (34 KB) |
| AArch64 | 9 | 10 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (106 KB) |
| RV64 | 16 | 17 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (254 KB) |

## QBE IL

```
# Constants at the boundaries of the immediate forms of each target.

export function l $big() {
@start
	ret 81985529216486895
}
```

## x86-64

```
0x00  f30f1efa            endbr64
0x04  48b8efcdab89674523  01     movabsq $0x123456789abcdef, %rax # imm = 0x123456789ABCDEF
0x0e  c3                  retq
```

## AArch64

```
0x00  d503245f  bti    c
0x04  a9bf7bfd  stp    x29, x30, [sp, #-0x10]!
0x08  910003fd  mov    x29, sp
0x0c  d299bde0  mov    x0, #0xcdef // =52719
0x10  f2b13560  movk   x0, #0x89ab, lsl #16
0x14  f2c8ace0  movk   x0, #0x4567, lsl #32
0x18  f2e02460  movk   x0, #0x123, lsl #48
0x1c  a8c17bfd  ldp    x29, x30, [sp], #0x10
0x20  d65f03c0  ret
```

## RV64

```
0x00  fe813823  sd     s0, -0x10(sp)
0x04  fe113c23  sd     ra, -0x8(sp)
0x08  ff010413  addi   s0, sp, -0x10
0x0c  1141      addi   sp, sp, -0x10
0x0e  00092537  lui    a0, 0x92
0x12  a2b5051b  addiw  a0, a0, -0x5d5
0x16  0532      slli   a0, a0, 0xc
0x18  3c550513  addi   a0, a0, 0x3c5
0x1c  0536      slli   a0, a0, 0xd
0x1e  abd50513  addi   a0, a0, -0x543
0x22  0532      slli   a0, a0, 0xc
0x24  def50513  addi   a0, a0, -0x211
0x28  01040113  addi   sp, s0, 0x10
0x2c  00843083  ld     ra, 0x8(s0)
0x30  6000      ld     s0, 0x0(s0)
0x32  8082      ret
```

## Goal

```smt2
; The goal of l $big().
;
; Each target starts at big loaded at #x0000000000010000, with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.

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

; The entry state of aarch64.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The stack pointer is SP_EL0.
(assert (= aarch64.s0.SP_EL0 #x00000000007ff000))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))

; The entry state of riscv64.
(assert (= riscv64.program.base #x0000000000010000))
(assert (= riscv64.s0.PC riscv64.program.base))
; The stack pointer is sp.
(assert (= riscv64.s0.x2 #x00000000007ff000))
; The return address is in ra.
(assert (= riscv64.s0.x1 #x0000000000040000))

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A 32-bit result of RV64 is sign extended.
(assert (not (and
  (= x86_64.outcome4 x86_64.Outcome.Undecoded)
  (= x86_64.s4.RIP #x0000000000040000)
  (= aarch64.outcome10 aarch64.Outcome.Undecoded)
  (= aarch64.s10.PC #x0000000000040000)
  (= riscv64.outcome17 riscv64.Outcome.Undecoded)
  (= riscv64.s17.PC #x0000000000040000)
  (= (select x86_64.s4.GPR #b00000) (select aarch64.s10.R #b00000))
  (= (select x86_64.s4.GPR #b00000) riscv64.s17.x10)
)))
(check-sat)
(get-value (x86_64.outcome4 x86_64.s4.RIP aarch64.outcome10 aarch64.s10.PC riscv64.outcome17 riscv64.s17.PC (select x86_64.s4.GPR #b00000) (select aarch64.s10.R #b00000) riscv64.s17.x10))
```

## Result

```
unsat
```
