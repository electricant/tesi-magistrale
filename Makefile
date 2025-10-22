PDFLATEX=pdflatex -file-line-error -halt-on-error
COLOR=| egrep --color=auto 'Warning|error|^'

SOURCES=tex/tesi.tex tex/abstract.tex tex/front.tex tex/intro.tex \
	tex/chapter1.tex tex/chapter2.tex tex/chapter3.tex tex/conclusion.tex

all: tesi slide

tesi: tesi.pdf
slide: slide.pdf

tesi.pdf: tex/tesi.tex tesi.bbl tesi.gls
	@$(PDFLATEX) $< $(COLOR)
	@$(PDFLATEX) $< $(COLOR)

tesi.bbl: tesi.aux tex/bibliography.bib
	bibtex tesi

tesi.gls: tesi.aux
	makeglossaries tesi

tesi.aux: $(SOURCES) images/* circuits/*
	@$(PDFLATEX) $< $(COLOR)

slide.pdf: tex/slide.tex images/* circuits/*
	@$(PDFLATEX) $< $(COLOR)
	@$(PDFLATEX) $< $(COLOR)

clean:
	@rm -f *.aux *acn *.acn *.acr *.alg *.glg *.glo *gls* *.ist *.log *.bbl *.blg *.toc *.nav *.out *.snm *.pdf

