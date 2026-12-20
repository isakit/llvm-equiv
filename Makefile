# Each test is a directory tests/<category>/<function> with the QBE IL of one
# function in func.ssa. The rules below compile it for each target, emit the
# SMT relation of each target with isakit, write the goal, run z3, and write
# a README that shows the files. See docs/ai/Design.md.

QBE ?= external/qbe/qbe
ISAKIT ?= ../isakit/build/isakit/bin/isakit
CLANG ?= clang
LLVM_OBJDUMP ?= llvm-objdump
Z3 ?= z3
PYTHON ?= python3
TIMEOUT ?= 300

SYSROOT := $(shell $(ISAKIT) --print-sysroot)
TESTS := $(patsubst %/func.ssa,%,$(wildcard tests/*/*/func.ssa))

# The number of steps of a relation is one more than the number of
# instructions of the function, which bounds its paths when it has no loops.
STEPS = $$(( $$($(LLVM_OBJDUMP) -d --no-show-raw-insn \
	--disassemble-symbols=$(notdir $*) $< | grep -cE '^ +[0-9a-f]+:') + 1 ))

SMT = $(ISAKIT) --program=$< --symbol=$(notdir $*) --emit=smt \
	--steps=$(STEPS) --flat-memory

check: $(TESTS:%=%/result.txt) $(TESTS:%=%/README.md)
	@failed=0; for t in $(TESTS); do \
	  r=$$(head -n 1 $$t/result.txt); \
	  if [ "$$r" = unsat ]; then echo "$$t: equivalent"; \
	  else echo "$$t: $${r:-no answer}"; failed=1; fi; \
	done; exit $$failed

%/x86_64.s: %/func.ssa
	$(QBE) -t amd64_sysv -o $@ $<

%/aarch64.s: %/func.ssa
	$(QBE) -t arm64 -o $@ $<

%/riscv64.s: %/func.ssa
	$(QBE) -t rv64 -o $@ $<

%/x86_64.o: %/x86_64.s
	$(CLANG) --target=x86_64-linux-gnu -c -o $@ $<

%/aarch64.o: %/aarch64.s
	$(CLANG) --target=aarch64-linux-gnu -c -o $@ $<

# RV64 objects are assembled without linker relaxation, so that the branches
# within a function have no relocations.
%/riscv64.o: %/riscv64.s
	$(CLANG) --target=riscv64-linux-gnu -mno-relax -c -o $@ $<

%/x86_64.smt2: %/x86_64.o
	$(SMT) --target=x86_64 --config=$(SYSROOT)/x86_64/configs/user.yaml \
	  --smt-prefix=x86_64. -o $@

%/aarch64.smt2: %/aarch64.o
	$(SMT) --target=aarch64 --config=configs/aarch64.yaml \
	  --smt-prefix=aarch64. -o $@

%/riscv64.smt2: %/riscv64.o
	$(SMT) --target=riscv64 --config=$(SYSROOT)/riscv64/configs/user.yaml \
	  --smt-prefix=riscv64. -o $@

%/goal.smt2: %/func.ssa %/x86_64.smt2 %/aarch64.smt2 %/riscv64.smt2
	$(PYTHON) -I tools/goal.py $* > $@

# The model after unsat does not exist, and z3 reports that.
%/result.txt: %/x86_64.smt2 %/aarch64.smt2 %/riscv64.smt2 %/goal.smt2
	cat $^ | $(Z3) -in -T:$(TIMEOUT) | grep -v 'model is not available' > $@ \
	  || true

%/README.md: %/func.ssa %/x86_64.o %/aarch64.o %/riscv64.o %/goal.smt2 \
	    %/result.txt
	LLVM_OBJDUMP=$(LLVM_OBJDUMP) $(PYTHON) -I tools/readme.py $* > $@

clean:
	rm -f $(foreach t,$(TESTS),$t/*.o $t/*.smt2 $t/result.txt $t/README.md)

.SECONDARY:
.PHONY: check clean
