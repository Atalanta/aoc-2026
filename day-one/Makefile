GUILE_SPEC_DIR ?= $(HOME)/Developer/guile-spec

.PHONY: help test run
help:
	@printf '%s\n' \
		'make test  Run the Day 1 specs' \
		'make run   Print the Day 1 answer'

test:
	@guile --no-auto-compile -L "$(GUILE_SPEC_DIR)/module" \
		-s "$(GUILE_SPEC_DIR)/guile-spec" "$(CURDIR)/spec/day-one-spec.scm"

run:
	@guile --no-auto-compile -s run-day-one.scm
