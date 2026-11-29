# Esports Platform – NSWI130 architecture assignment

Architecture design of an esports matchmaking and tournament platform, described with the C4 model.

- `featureDiscovery` – user stories per actor
- `FeatureBreakdown.md` – core features broken down into steps and responsibilities
- `esports_c4_diagrams.tex` – all C4 diagrams (Beamer + TikZ)
- `esports_presentation.tex` – architecture overview presentation (Beamer)

## Building the slides

Requires a TeX distribution with `pdflatex` and `latexmk` (e.g. TeX Live).

```sh
make                          # build all decks (esports_c4_diagrams.pdf, esports_presentation.pdf)
make esports_c4_diagrams.pdf  # build a single deck
make clean                    # remove auxiliary files, keep the PDFs
make distclean                # remove auxiliary files and the PDFs
```

Without `make`, compile a deck directly with `latexmk -pdf esports_c4_diagrams.tex` (or `pdflatex esports_c4_diagrams.tex`).
