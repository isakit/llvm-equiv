# Each test is a directory tests/<category>/<function> with the LLVM IR of one
# function in func.ll. The rules below compile it for each target with llc,
# link it at a fixed address, emit the SMT relation of each target with
# isakit, write the goal, run z3, and write a README that shows the files. See
# docs/ai/Design.md.

LLVM_VERSION := 19

LLC ?= llc-$(LLVM_VERSION)
CLANG ?= clang-$(LLVM_VERSION)
LLD ?= ld.lld-$(LLVM_VERSION)
LLVM_OBJDUMP ?= llvm-objdump-$(LLVM_VERSION)
LLVM_NM ?= llvm-nm-$(LLVM_VERSION)
ISAKIT ?= ../isakit/build/isakit/bin/isakit
Z3 ?= z3
PYTHON ?= python3
TIMEOUT ?= 300

ifneq ($(MAKECMDGOALS),clean)
LLC_VERSION := $(shell $(LLC) --version 2>/dev/null | \
	sed -n 's/.*LLVM version \([0-9]*\)\..*/\1/p')
ifneq ($(LLC_VERSION),$(LLVM_VERSION))
$(error $(LLC) is not LLVM $(LLVM_VERSION))
endif
endif

SYSROOT := $(shell $(ISAKIT) --print-sysroot)
TESTS := $(patsubst %/func.ll,%,$(wildcard tests/*/*/func.ll))

# The function of a test, named after its directory.
FUNC = $(notdir $(@D))

# The number of steps of a relation is one more than the number of
# instructions of the function, which bounds its paths when it has no loops.
# The function is the only code of .text.
STEPS = $$(( $$($(LLVM_OBJDUMP) -d --no-show-raw-insn -j .text $< | \
	grep -cE '^ +[0-9a-f]+:') + 1 ))

SMT = $(ISAKIT) --program=$< --symbol=$(FUNC) --emit=smt \
	--steps=$(STEPS) --flat-memory

check: $(TESTS:%=%/result.txt) $(TESTS:%=%/README.md)
	@failed=0; for t in $(TESTS); do \
	  r=$$(head -n 1 $$t/result.txt); \
	  if [ "$$r" = unsat ]; then echo "$$t: equivalent"; \
	  else echo "$$t: $${r:-no answer}"; failed=1; fi; \
	done; exit $$failed

%/x86_64.s: %/func.ll
	$(LLC) -O2 -mtriple=x86_64-linux-gnu -o $@ $<

%/aarch64.s: %/func.ll
	$(LLC) -O2 -mtriple=aarch64-linux-gnu -o $@ $<

%/riscv64.s: %/func.ll
	$(LLC) -O2 -mtriple=riscv64-linux-gnu -mattr=+m,+a,+f,+d,+c -o $@ $<

%/x86_64.o: %/x86_64.s
	$(CLANG) --target=x86_64-linux-gnu -c -o $@ $<

%/aarch64.o: %/aarch64.s
	$(CLANG) --target=aarch64-linux-gnu -c -o $@ $<

# RV64 objects are assembled without linker relaxation, so that the linker
# leaves the instructions that llc emitted.
%/riscv64.o: %/riscv64.s
	$(CLANG) --target=riscv64-linux-gnu -mno-relax -c -o $@ $<

# The function is the only code of the program, at the start of .text.
%.elf: %.o
	$(LLD) -static -e $(FUNC) --section-start=.text=0x10000 -o $@ $<

%/x86_64.smt2: %/x86_64.elf
	$(SMT) --target=x86_64 --config=$(SYSROOT)/x86_64/configs/user.yaml \
	  --smt-prefix=x86_64. -o $@

%/aarch64.smt2: %/aarch64.elf configs/aarch64.yaml
	$(SMT) --target=aarch64 --config=configs/aarch64.yaml \
	  --smt-prefix=aarch64. -o $@

%/riscv64.smt2: %/riscv64.elf
	$(SMT) --target=riscv64 --config=$(SYSROOT)/riscv64/configs/user.yaml \
	  --smt-prefix=riscv64. -o $@

%/goal.smt2: %/func.ll %/x86_64.elf %/aarch64.elf %/riscv64.elf \
	    %/x86_64.smt2 %/aarch64.smt2 %/riscv64.smt2 tools/goal.py
	$(PYTHON) -I tools/goal.py $* > $@

# The model after unsat does not exist, and z3 reports that.
%/result.txt: %/x86_64.smt2 %/aarch64.smt2 %/riscv64.smt2 %/goal.smt2
	cat $^ | $(Z3) -in -T:$(TIMEOUT) | grep -v 'model is not available' > $@ \
	  || true

%/README.md: %/func.ll %/x86_64.elf %/aarch64.elf %/riscv64.elf \
	    %/goal.smt2 %/result.txt tools/readme.py
	LLC=$(LLC) LLVM_OBJDUMP=$(LLVM_OBJDUMP) LLVM_NM=$(LLVM_NM) \
	  $(PYTHON) -I tools/readme.py $* > $@

clean:
	rm -f $(foreach t,$(TESTS),$t/*.o $t/*.elf $t/*.smt2 $t/result.txt \
	  $t/README.md)

.DELETE_ON_ERROR:
.SECONDARY:
.PHONY: check clean
