PUBLIC := ../public
LATEXMK := latexmk -lualatex -interaction=nonstopmode -halt-on-error -outdir=build

# The profile picture is optional. See ../src/assets/README.md.
PHOTOS := $(wildcard $(addprefix ../src/assets/profile.,jpg jpeg png webp JPG JPEG PNG WEBP))
ifneq ($(word 2,$(PHOTOS)),)
$(error Keep only one profile picture: $(PHOTOS))
endif
CONVERT := $(shell command -v magick || command -v convert)

.PHONY: all check clean photo
all: $(PUBLIC)/Alberto_Bandini-Resume.pdf $(PUBLIC)/Alberto_Bandini-Resume-IT.pdf

# Turned upright, cropped square and stripped of metadata (GPS position included).
# Rebuilt every time, so that removing or replacing the picture takes effect.
photo:
	@mkdir -p build
	@rm -f build/photo.jpg
ifneq ($(PHOTOS),)
	$(if $(CONVERT),,$(error The profile picture needs ImageMagick to be installed))
	$(CONVERT) $(PHOTOS) -auto-orient -background white -flatten \
	  -resize 600x600^ -gravity center -extent 600x600 -strip -quality 90 build/photo.jpg
endif

# The log goes to build/<name>.run.txt. Do not redirect to <name>.out, .log or .aux:
# TeX writes those itself and the build fails.
build/%.pdf: %.tex resume.cls photo
	$(LATEXMK) -g $< >build/$*.run.txt 2>&1 || { tail -n 40 build/$*.run.txt; exit 1; }

$(PUBLIC)/Alberto_Bandini-Resume.pdf: build/resume-en.pdf
	cp $< $@

$(PUBLIC)/Alberto_Bandini-Resume-IT.pdf: build/resume-it.pdf
	cp $< $@

check:
	sh check-text.sh $(PUBLIC)/Alberto_Bandini-Resume.pdf $(PUBLIC)/Alberto_Bandini-Resume-IT.pdf

clean:
	rm -rf build
