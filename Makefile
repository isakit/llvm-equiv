PYTHON ?= python3

check:
	$(PYTHON) -I tools/tv.py tests/*.ssa

.PHONY: check
