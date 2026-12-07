D2 ?= d2

SOURCES := $(shell find . -name '*.d2' -not -path './.git/*')
SVGS := $(SOURCES:.d2=.svg)

.DEFAULT_GOAL := all
.PHONY: all png watch check clean

all: $(SVGS) ## Gera o SVG de todo .d2 que mudou

# Every source is a prerequisite because a .d2 can import another one (...@file).
%.svg: %.d2 $(SOURCES)
	$(D2) $< $@

png: $(SVGS) ## Gera também um PNG de cada SVG (precisa do rsvg-convert: brew install librsvg)
	@for svg in $(SVGS); do rsvg-convert -z 2 -b white "$$svg" -o "$${svg%.svg}.png"; done

watch: ## Abre o diagrama no navegador e recarrega a cada mudança: make watch f=case-cell-shop/architecture.d2
	$(D2) --watch $(f)

check: ## Valida a sintaxe de todos os .d2 sem gerar imagem
	@for src in $(SOURCES); do $(D2) validate "$$src" || exit 1; done

clean: ## Apaga as imagens geradas
	rm -f $(SVGS) $(SVGS:.svg=.png)
