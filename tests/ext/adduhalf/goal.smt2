; The goal of w $adduhalf(w %a, uh %b).
;
; Each target starts at adduhalf loaded at #x0000000000010000, with the return address #x0000000000040000.
; The goal is unsat when every target returns and the results agree.

; The parameters.
(declare-const a (_ BitVec 32))
(declare-const b (_ BitVec 16))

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
; The parameter %b is in rsi.
(assert (= ((_ extract 15 0) (select x86_64.s0.GPR #b00110)) b))

; The entry state of aarch64.
(assert (= aarch64.program.base #x0000000000010000))
(assert (= aarch64.s0.PC aarch64.program.base))
; The stack pointer is SP_EL0.
(assert (= aarch64.s0.SP_EL0 #x00000000007ff000))
; The return address is in x30.
(assert (= (select aarch64.s0.R #b11110) #x0000000000040000))
; The parameter %a is in x0.
(assert (= ((_ extract 31 0) (select aarch64.s0.R #b00000)) a))
; The parameter %b is in x1.
(assert (= ((_ extract 15 0) (select aarch64.s0.R #b00001)) b))

; The entry state of riscv64.
(assert (= riscv64.program.base #x0000000000010000))
(assert (= riscv64.s0.PC riscv64.program.base))
; The stack pointer is sp.
(assert (= riscv64.s0.x2 #x00000000007ff000))
; The return address is in ra.
(assert (= riscv64.s0.x1 #x0000000000040000))
; The parameter %a is in a0, sign extended.
(assert (= riscv64.s0.x10 ((_ sign_extend 32) a)))
; The parameter %b is in a1, zero extended.
(assert (= riscv64.s0.x11 ((_ zero_extend 48) b)))

; Every target returns to the return address after its steps, which is outside
; the program and so has the outcome Undecoded, and the results agree in the bits
; of the return type. A 32-bit result of RV64 is sign extended.
(assert (not (and
  (= x86_64.outcome5 x86_64.Outcome.Undecoded)
  (= x86_64.s5.RIP #x0000000000040000)
  (= aarch64.outcome8 aarch64.Outcome.Undecoded)
  (= aarch64.s8.PC #x0000000000040000)
  (= riscv64.outcome12 riscv64.Outcome.Undecoded)
  (= riscv64.s12.PC #x0000000000040000)
  (= ((_ extract 31 0) (select x86_64.s5.GPR #b00000)) ((_ extract 31 0) (select aarch64.s8.R #b00000)))
  (= ((_ extract 31 0) (select x86_64.s5.GPR #b00000)) ((_ extract 31 0) riscv64.s12.x10))
  (= riscv64.s12.x10 ((_ sign_extend 32) ((_ extract 31 0) riscv64.s12.x10)))
)))
(check-sat)
(get-value (a b x86_64.outcome5 x86_64.s5.RIP aarch64.outcome8 aarch64.s8.PC riscv64.outcome12 riscv64.s12.PC (select x86_64.s5.GPR #b00000) (select aarch64.s8.R #b00000) riscv64.s12.x10))
