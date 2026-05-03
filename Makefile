# Makefile for second-brain extension

# Extension name from package.json
EXTENSION_NAME = second-brain

.PHONY: help setup lint lint-fix link unlink reload

## help: Show this help message
help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@grep -E '^## [-a-zA-Z0-9_]+:' Makefile | sed 's/## //g' | awk -F: '{printf "  %-15s %s\n", $$1, $$2}'

## setup: Install dependencies
setup:
	npm install

## lint: Run markdown linting
lint:
	npm run lint

## lint-fix: Fix markdown linting issues automatically
lint-fix:
	npm run lint:fix

## link: Link this repository as a Gemini extension for development
link:
	gemini extensions link .

## unlink: Unlink the Gemini extension
unlink:
	gemini extensions uninstall $(EXTENSION_NAME)

## reload: Reload the extension (unlink and link again)
reload:
	-$(MAKE) unlink
	$(MAKE) link
