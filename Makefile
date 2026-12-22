.DEFAULT_GOAL := help
.PHONY: help check lint lint-markdown lint-actions secrets build serve

help:  ## list the targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  make %-14s %s\n", $$1, $$2}'

check: lint secrets build  ## everything a finished change must pass

lint: lint-markdown lint-actions  ## all linters, read-only

lint-markdown:  ## rumdl, includes relative links to .md files
	rumdl check .

lint-actions:  ## actionlint on the workflows
	actionlint

secrets:  ## gitleaks over the Git history
	gitleaks git . --redact

build:  ## build the site into public/, warnings fail the build
	hugo build --minify --panicOnWarning

serve:  ## serve the site locally and reload on changes
	hugo server --disableFastRender
