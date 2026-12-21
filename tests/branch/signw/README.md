# signw

| | |
|---|---|
| Function | `signw` |
| Category | [branch](..) |
| Result | equivalent ([result.txt](result.txt)) |
| LLVM IR | [func.ll](func.ll) |
| Compiler | llc 19.1.7 |
| Goal | [goal.smt2](goal.smt2) |

| Target | Instructions | Steps | Assembly | Relation |
|---|---|---|---|---|
| x86-64 | 9 | 10 | [x86_64.s](x86_64.s) | [x86_64.smt2](x86_64.smt2) (155 KB) |
| AArch64 | 4 | 5 | [aarch64.s](aarch64.s) | [aarch64.smt2](aarch64.smt2) (19 KB) |
| RV64 | 6 | 7 | [riscv64.s](riscv64.s) | [riscv64.smt2](riscv64.smt2) (21 KB) |

## LLVM IR

```llvm
; Conditional branches and phis.

define signext i32 @signw(i32 signext %x) {
start:
  %p = icmp sgt i32 %x, 0
  br i1 %p, label %pos, label %notpos
pos:
  ret i32 1
notpos:
  %z = icmp eq i32 %x, 0
  br i1 %z, label %zero, label %negative
zero:
  ret i32 0
negative:
  ret i32 -1
}
```

## x86-64

```
0x10000  85ff        testl  %edi, %edi
0x10002  7e06        jle    0x1000a
0x10004  b801000000  movl   $0x1, %eax
0x10009  c3          retq
0x1000a  7406        je     0x10012
0x1000c  b8ffffffff  movl   $0xffffffff, %eax # imm = 0xFFFFFFFF
0x10011  c3          retq
0x10012  31c0        xorl   %eax, %eax
0x10014  c3          retq
```

## AArch64

```
0x10000  7100001f  cmp    w0, #0x0
0x10004  5a9f03e8  csetm  w8, ne
0x10008  1a9fd500  csinc  w0, w8, wzr, le
0x1000c  d65f03c0  ret
```

## RV64

```
0x10000  00a05463  blez   a0, 0x10008
0x10004  4505      li     a0, 0x1
0x10006  8082      ret
0x10008  dd7d      beqz   a0, 0x10006
0x1000a  557d      li     a0, -0x1
0x1000c  8082      ret
```

## Goal

```smt2
; The goal of i32 signext @signw(i32 signext %x).
;
; Each target starts at signw with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const x (_ BitVec 32))
(declare-const riscv64.free.x2 (_ BitVec 64))

; The entry state of x86_64.
; signw is linked at #x0000000000010000.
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
; signw is linked at #x0000000000010000.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))
; The parameter %x is in x0.
(assert (= ((_ extract 31 0) (select aarch64.s0.R #b00000)) x))

; The entry state of riscv64.
; signw is linked at #x0000000000010000.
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
  (= x86_64.outcome10 x86_64.Outcome.Undecoded)
  (= x86_64.s10.RIP #x0000000000040000)
  (= aarch64.outcome5 aarch64.Outcome.Undecoded)
  (= aarch64.s5.PC #x0000000000040000)
  (= riscv64.outcome7 riscv64.Outcome.Undecoded)
  (= riscv64.s7.PC #x0000000000040000)
  (= ((_ extract 31 0) (select x86_64.s10.GPR #b00000)) ((_ extract 31 0) (select aarch64.s5.R #b00000)))
  (= ((_ extract 31 0) (select x86_64.s10.GPR #b00000)) ((_ extract 31 0) riscv64.s7.x10))
  (= riscv64.s7.x10 ((_ sign_extend 32) ((_ extract 31 0) riscv64.s7.x10)))
)))
(check-sat)
(get-value (x x86_64.outcome10 x86_64.s10.RIP aarch64.outcome5 aarch64.s5.PC riscv64.outcome7 riscv64.s7.PC (select x86_64.s10.GPR #b00000) (select aarch64.s5.R #b00000) riscv64.s7.x10))
```

## Result

```
unsat
```
