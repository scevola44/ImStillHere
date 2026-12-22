PUBLIC := ../public
LATEXMK := latexmk -lualatex -interaction=nonstopmode -halt-on-error -outdir=build

.PHONY: all check clean
all: $(PUBLIC)/Alberto_Bandini-Resume.pdf $(PUBLIC)/Alberto_Bandini-Resume-IT.pdf

build/%.pdf: %.tex resume.cls
	$(LATEXMK) $<

$(PUBLIC)/Alberto_Bandini-Resume.pdf: build/resume-en.pdf
	cp $< $@

$(PUBLIC)/Alberto_Bandini-Resume-IT.pdf: build/resume-it.pdf
	cp $< $@

check:
	sh check-text.sh $(PUBLIC)/Alberto_Bandini-Resume.pdf $(PUBLIC)/Alberto_Bandini-Resume-IT.pdf

clean:
	rm -rf build
