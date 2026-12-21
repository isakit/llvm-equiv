# big

| | |
|---|---|
| Function | `big` |
| Category | [imm](..) |
| Result | equivalent ([result.txt](result.txt)) |
| LLVM IR | [func.ll](func.ll) |
| Compiler | llc 19.1.7 |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 2 | 3 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (23 KB) |
| AArch64 | 5 | 6 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (21 KB) |
| RV64 | 3 | 4 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (19 KB) |

## LLVM IR

```llvm
; Constants at the boundaries of the immediate forms of each target.

define i64 @big() {
  ret i64 81985529216486895
}
```

## x86-64

```
0x10000  48b8efcdab89674523  01     movabsq $0x123456789abcdef, %rax # imm = 0x123456789ABCDEF
0x1000a  c3                  retq
```

## AArch64

```
0x10000  d299bde0  mov    x0, #0xcdef // =52719
0x10004  f2b13560  movk   x0, #0x89ab, lsl #16
0x10008  f2c8ace0  movk   x0, #0x4567, lsl #32
0x1000c  f2e02460  movk   x0, #0x123, lsl #48
0x10010  d65f03c0  ret
```

## RV64

```
0x10000  00011537  lui    a0, 0x11
0x10004  01053503  ld     a0, 0x10(a0)
0x10008  8082      ret
```

## Goal

```smt2
; The goal of i64 @big().
;
; Each target starts at big with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const riscv64.free.x2 (_ BitVec 64))

; The entry state of x86_64.
; big is linked at #x0000000000010000.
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
; big is linked at #x0000000000010000.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))

; The entry state of riscv64.
; big is linked at #x0000000000010000.
(assert (= riscv64.program.base #x0000000000010000))
(assert (= riscv64.s0.PC riscv64.program.base))
; The stack pointer is sp.
(assert (= riscv64.free.x2 #x00000000007ff000))
; The return address is in ra.
(assert (= riscv64.s0.x1 #x0000000000040000))
; The 8 bytes of data at #x0000000000011010.
(assert (and
  (= (select riscv64.e0 #x0000000000011010) #xef)
  (= (select riscv64.e0 #x0000000000011011) #xcd)
  (= (select riscv64.e0 #x0000000000011012) #xab)
  (= (select riscv64.e0 #x0000000000011013) #x89)
  (= (select riscv64.e0 #x0000000000011014) #x67)
  (= (select riscv64.e0 #x0000000000011015) #x45)
  (= (select riscv64.e0 #x0000000000011016) #x23)
  (= (select riscv64.e0 #x0000000000011017) #x01)))

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A result with an extension attribute is extended as the
; target extends it.
(assert (not (and
  (= x86_64.outcome3 x86_64.Outcome.Undecoded)
  (= x86_64.s3.RIP #x0000000000040000)
  (= aarch64.outcome6 aarch64.Outcome.Undecoded)
  (= aarch64.s6.PC #x0000000000040000)
  (= riscv64.outcome4 riscv64.Outcome.Undecoded)
  (= riscv64.s4.PC #x0000000000040000)
  (= (select x86_64.s3.GPR #b00000) (select aarch64.s6.R #b00000))
  (= (select x86_64.s3.GPR #b00000) riscv64.s4.x10)
)))
(check-sat)
(get-value (x86_64.outcome3 x86_64.s3.RIP aarch64.outcome6 aarch64.s6.PC riscv64.outcome4 riscv64.s4.PC (select x86_64.s3.GPR #b00000) (select aarch64.s6.R #b00000) riscv64.s4.x10))
```

## Result

```
unsat
```
