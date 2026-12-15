PUBLIC := ../public
LATEXMK := latexmk -lualatex -interaction=nonstopmode -halt-on-error -outdir=build

.PHONY: all clean
all: $(PUBLIC)/Alberto_Bandini-Resume.pdf $(PUBLIC)/Alberto_Bandini-Resume-IT.pdf

build/%.pdf: %.tex resume.cls
	$(LATEXMK) $<

$(PUBLIC)/Alberto_Bandini-Resume.pdf: build/resume-en.pdf
	cp $< $@

$(PUBLIC)/Alberto_Bandini-Resume-IT.pdf: build/resume-it.pdf
	cp $< $@

clean:
	rm -rf build
