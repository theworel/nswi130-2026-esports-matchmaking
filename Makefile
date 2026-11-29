LATEXMK := latexmk -pdf -interaction=nonstopmode -halt-on-error
# Beamer files latexmk does not clean by default
EXTRA_EXT := nav snm vrb

SOURCES := $(wildcard *.tex)
PDFS    := $(SOURCES:.tex=.pdf)

.PHONY: all clean distclean

all: $(PDFS)

%.pdf: %.tex
	$(LATEXMK) $<

# Remove auxiliary files, keep the PDFs
clean:
	latexmk -c $(SOURCES)
	rm -f $(foreach e,$(EXTRA_EXT),$(SOURCES:.tex=.$(e)))

# Remove auxiliary files and the PDFs
distclean:
	latexmk -C $(SOURCES)
	rm -f $(foreach e,$(EXTRA_EXT),$(SOURCES:.tex=.$(e)))
