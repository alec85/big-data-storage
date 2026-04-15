SHELL := /bin/bash

.PHONY: validate build-sample build-examples build-all

validate:
	./build/validate.sh

build-sample:
	mkdir -p build/out
	mkdir -p /tmp/quarto-cache /tmp/deno /tmp/xdg-cache /tmp/quarto-home
	@echo "Building sample templates (slides + reader + briefing)..."
	HOME=/tmp/quarto-home XDG_CACHE_HOME=/tmp/xdg-cache DENO_DIR=/tmp/deno QUARTO_CACHE_DIR=/tmp/quarto-cache quarto render templates/slides/ue_template.qmd --output-dir build/out --output ue_template.html
	@if [ -f templates/slides/ue_template.html ]; then cp templates/slides/ue_template.html build/out/ue_template.html; fi
	pdflatex -interaction=nonstopmode -halt-on-error -output-directory build/out templates/reader/reader_template.tex
	pdflatex -interaction=nonstopmode -halt-on-error -output-directory build/out templates/briefing/briefing_template.tex
	@echo "Build complete: build/out"

build-all:
	@echo "build-all currently builds templates only. Add full UE builds in Phase 2/3."
	$(MAKE) build-sample

build-examples:
	mkdir -p build/out
	mkdir -p /tmp/quarto-cache /tmp/deno /tmp/xdg-cache /tmp/quarto-home
	@echo "Building UE01/UE02 example artifacts..."
	HOME=/tmp/quarto-home XDG_CACHE_HOME=/tmp/xdg-cache DENO_DIR=/tmp/deno QUARTO_CACHE_DIR=/tmp/quarto-cache quarto render examples/UE01/slides.qmd --output-dir build/out --output UE01_slides.html
	HOME=/tmp/quarto-home XDG_CACHE_HOME=/tmp/xdg-cache DENO_DIR=/tmp/deno QUARTO_CACHE_DIR=/tmp/quarto-cache quarto render examples/UE02/slides.qmd --output-dir build/out --output UE02_slides.html
	@if [ -f examples/UE01/UE01_slides.html ]; then cp examples/UE01/UE01_slides.html build/out/UE01_slides.html; fi
	@if [ -f examples/UE02/UE02_slides.html ]; then cp examples/UE02/UE02_slides.html build/out/UE02_slides.html; fi
	pdflatex -interaction=nonstopmode -halt-on-error -output-directory build/out -jobname UE01_reader examples/UE01/reader.tex
	pdflatex -interaction=nonstopmode -halt-on-error -output-directory build/out -jobname UE01_briefing examples/UE01/briefing.tex
	pdflatex -interaction=nonstopmode -halt-on-error -output-directory build/out -jobname UE02_reader examples/UE02/reader.tex
	pdflatex -interaction=nonstopmode -halt-on-error -output-directory build/out -jobname UE02_briefing examples/UE02/briefing.tex
	@echo "Example build complete: build/out"
