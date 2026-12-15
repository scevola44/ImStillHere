# Resume (LaTeX)

| File            | Contents                  |
| --------------- | ------------------------- |
| `resume.cls`    | Shared layout and colours |
| `resume-en.tex` | English content           |
| `resume-it.tex` | Italian content           |

```sh
make        # builds both PDFs and copies them to ../public/
make clean  # removes build/
```

Needs a TeX distribution with `latexmk` and LuaLaTeX (e.g. MacTeX).

The `.tex` files are written by hand. When your experience changes, update both
them and `src/data/resume*.json`, then run `make` and commit the PDFs: CI does
not compile LaTeX.

The resume is public, so keep the phone number out of it.
