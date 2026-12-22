#!/bin/sh
# An ATS reads the extracted text, not the page: old LuaTeX (1.17, TeX Live 2023)
# renders fine but extracts one letter at a time. Needs pdftotext (poppler-utils).
# Usage: check-text.sh file.pdf...
status=0
for pdf in "$@"; do
  text=$(pdftotext "$pdf" -) || { status=1; continue; }
  for word in "Alberto Bandini" "alberto.bandini.work@posteo.eu" \
    "linkedin.com/in/albertobandini" "github.com/Scevola44"; do
    printf '%s\n' "$text" | grep -qF "$word" || {
      echo "$pdf: cannot extract '$word'"
      status=1
    }
  done
done
exit $status
