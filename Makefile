VARIANT ?=

# rendercv may be installed via `uv tool` / pipx, which do not always land on PATH.
RENDERCV ?= $(shell command -v rendercv 2>/dev/null || echo $$HOME/.local/bin/rendercv)

# Pin the PDF creation timestamp so renders are reproducible: without this, every
# `make cv` rewrites JY_Liu_CV.pdf with a new timestamp and git shows a binary diff
# even when the content did not change. Verified: two renders with a fixed epoch are
# byte-identical. Only affects PDF metadata, nothing visible on the page.
SOURCE_DATE_EPOCH ?= 1700000000
export SOURCE_DATE_EPOCH

.PHONY: cv new-variant clean
.DEFAULT_GOAL := cv

cv: ## Render base CV, or variants/$(VARIANT).yaml -> out/$(VARIANT).pdf
ifdef VARIANT
	@test -f variants/$(VARIANT).yaml || { echo "error: variants/$(VARIANT).yaml not found"; echo "       create it first: make new-variant VARIANT=$(VARIANT)"; exit 1; }
	@mkdir -p out
	@# rendercv resolves output paths relative to the input YAML's directory, not cwd.
	$(RENDERCV) render variants/$(VARIANT).yaml --pdf-path ../out/$(VARIANT).pdf
else
	$(RENDERCV) render JY_Liu_CV.yaml --pdf-path JY_Liu_CV.pdf
endif

new-variant: ## Clone the base CV into variants/$(VARIANT).yaml for per-JD tailoring
	@test -n "$(VARIANT)" || { echo "error: VARIANT is required, e.g. make new-variant VARIANT=acme-backend"; exit 1; }
	@mkdir -p variants
	@test ! -f variants/$(VARIANT).yaml || { echo "error: variants/$(VARIANT).yaml already exists"; exit 1; }
	cp JY_Liu_CV.yaml variants/$(VARIANT).yaml
	@echo "created variants/$(VARIANT).yaml - edit it, then: make cv VARIANT=$(VARIANT)"

clean: ## Remove intermediate rendercv output and rendered variants
	rm -rf rendercv_output out
