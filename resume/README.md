# Resume (LaTeX)

| File            | Contents                  |
| --------------- | ------------------------- |
| `resume.cls`    | Shared layout and colours |
| `resume-en.tex` | English content           |
| `resume-it.tex` | Italian content           |

```sh
make        # builds both PDFs and copies them to ../public/
make check  # fails if key text cannot be extracted from the PDFs
make clean  # removes build/
```

The compiler output of each resume is in `build/<name>.run.txt`; its last lines
are printed when the build fails, so there is no need to redirect it by hand.

Needs a TeX distribution with `latexmk` and LuaLaTeX from TeX Live 2025 or later
(e.g. a current MacTeX). TeX Live 2023 (LuaTeX 1.17) produces PDFs that look
right but whose text is extracted one letter at a time, which breaks ATS parsing.

The `.tex` files are written by hand. When your experience changes, update both
them and `src/data/resume*.json`, then run `make` and commit the PDFs. The deploy
builds them again from the sources, so the published ones are always current; the
committed copies are what local `npm run dev` serves. The profile picture is
described in [`src/assets/`](../src/assets/README.md); building with one needs
ImageMagick. On pull requests CI also compiles them, and checks
the text of both the committed and the freshly built PDFs.

The resume is public, so keep the phone number out of it.
