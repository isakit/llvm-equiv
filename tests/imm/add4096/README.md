# add4096

| | |
|---|---|
| Function | `add4096` |
| Category | [imm](..) |
| Result | equivalent ([result.txt](result.txt)) |
| LLVM IR | [func.ll](func.ll) |
| Compiler | llc 19.1.7 |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 2 | 3 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (23 KB) |
| AArch64 | 2 | 3 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (7 KB) |
| RV64 | 3 | 4 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (7 KB) |

## LLVM IR

```llvm
; Constants at the boundaries of the immediate forms of each target.

define signext i32 @add4096(i32 signext %a) {
  %r = add i32 %a, 4096
  ret i32 %r
}
```

## x86-64

```
0x10000  8d8700100000  leal   0x1000(%rdi), %eax
0x10006  c3            retq
```

## AArch64

```
0x10000  11400400  add    w0, w0, #0x1, lsl #12 // =0x1000
0x10004  d65f03c0  ret
```

## RV64

```
0x10000  6585  lui    a1, 0x1
0x10002  9d2d  addw   a0, a0, a1
0x10004  8082  ret
```

## Goal

```smt2
; The goal of i32 signext @add4096(i32 signext %a).
;
; Each target starts at add4096 with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const a (_ BitVec 32))
(declare-const riscv64.free.x2 (_ BitVec 64))

; The entry state of x86_64.
; add4096 is linked at #x0000000000010000.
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

; The entry state of aarch64.
; add4096 is linked at #x0000000000010000.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))
; The parameter %a is in x0.
(assert (= ((_ extract 31 0) (select aarch64.s0.R #b00000)) a))

; The entry state of riscv64.
; add4096 is linked at #x0000000000010000.
(assert (= riscv64.program.base #x0000000000010000))
(assert (= riscv64.s0.PC riscv64.program.base))
; The stack pointer is sp.
(assert (= riscv64.free.x2 #x00000000007ff000))
; The return address is in ra.
(assert (= riscv64.s0.x1 #x0000000000040000))
; The parameter %a is in a0, sign extended to 64 bits.
(assert (= riscv64.s0.x10 ((_ sign_extend 32) a)))

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A result with an extension attribute is extended as the
; target extends it.
(assert (not (and
  (= x86_64.outcome3 x86_64.Outcome.Undecoded)
  (= x86_64.s3.RIP #x0000000000040000)
  (= aarch64.outcome3 aarch64.Outcome.Undecoded)
  (= aarch64.s3.PC #x0000000000040000)
  (= riscv64.outcome4 riscv64.Outcome.Undecoded)
  (= riscv64.s4.PC #x0000000000040000)
  (= ((_ extract 31 0) (select x86_64.s3.GPR #b00000)) ((_ extract 31 0) (select aarch64.s3.R #b00000)))
  (= ((_ extract 31 0) (select x86_64.s3.GPR #b00000)) ((_ extract 31 0) riscv64.s4.x10))
  (= riscv64.s4.x10 ((_ sign_extend 32) ((_ extract 31 0) riscv64.s4.x10)))
)))
(check-sat)
(get-value (a x86_64.outcome3 x86_64.s3.RIP aarch64.outcome3 aarch64.s3.PC riscv64.outcome4 riscv64.s4.PC (select x86_64.s3.GPR #b00000) (select aarch64.s3.R #b00000) riscv64.s4.x10))
```

## Result

```
unsat
```
