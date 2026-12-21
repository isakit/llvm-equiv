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
