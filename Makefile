SERVICES := $(notdir $(patsubst %/,%,$(wildcard services/*/)))
SVC ?= $(SERVICES)
TARGETS := setup lint test build run gen
.PHONY: $(TARGETS) up down

$(TARGETS):
	@set -e; for s in $(SVC); do echo "==> $$s: $@"; $(MAKE) --no-print-directory -C services/$$s $@; done

up:
	docker compose -f deploy/compose.yaml up --build -d
down:
	docker compose -f deploy/compose.yaml down
