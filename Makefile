# Build the KDP interior PDF. Requires a TeX installation
# (TeX Live / MacTeX / MiKTeX) providing pdflatex or latexmk.

.PHONY: all clean

all: main.pdf

main.pdf: main.tex chapters/chapter-01.tex chapters/chapter-02.tex
	pdflatex -interaction=nonstopmode main.tex
	pdflatex -interaction=nonstopmode main.tex

clean:
	rm -f main.aux main.log main.out main.toc main.pdf
