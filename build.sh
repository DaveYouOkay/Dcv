#!/usr/bin/env bash
# Dcv — build the resume PDF with one theme.
#
# Usage: ./build.sh [theme-name] [output-name]
#   ./build.sh                       -> theme-light, output/CV_<Last>_<First>_Light.pdf
#   ./build.sh theme-sakura
#   ./build.sh theme-sakura MyResume -> output/MyResume.pdf
set -eu

cd "$(dirname "$0")"

THEME="${1:-theme-light}"
case "$THEME" in theme-*) ;; *) THEME="theme-$THEME" ;; esac   # "sakura" also works

if ! grep -q "DeclareOption{$THEME}" resume-themes.sty; then
    echo "Unknown theme '$THEME'. Available themes:"
    sed -n 's/^\\DeclareOption{\(theme-[^}]*\)}.*/  \1/p' resume-themes.sty
    exit 1
fi

# Read a single-line \newcommand{\cvXxx}{value} from main.tex, made filename-safe
read_field() {
    sed -n "s/^\\\\newcommand{\\\\$1}{\\([^}]*\\)}.*/\\1/p" main.tex | head -n1 \
        | tr ' ' '_' | tr -cd '[:alnum:]_-'
}

if [ -n "${2:-}" ]; then
    OUTPUT="$2"
else
    SUFFIX="${THEME#theme-}"
    SUFFIX="$(printf '%s' "${SUFFIX:0:1}" | tr '[:lower:]' '[:upper:]')${SUFFIX:1}"
    LAST="$(read_field cvLastName)"; FIRST="$(read_field cvFirstName)"
    OUTPUT="CV${LAST:+_$LAST}${FIRST:+_$FIRST}_${SUFFIX}"
fi

OUTDIR="build"
mkdir -p "$OUTDIR" output
echo "Building $OUTPUT.pdf with $THEME..."

if command -v latexmk >/dev/null 2>&1; then
    latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir="$OUTDIR" \
        -jobname="$OUTPUT" -usepretex="\PassOptionsToClass{$THEME}{resume}" main.tex
elif command -v pdflatex >/dev/null 2>&1; then
    for pass in 1 2; do   # two passes so TikZ overlay positions settle
        pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$OUTDIR" \
            -jobname="$OUTPUT" "\PassOptionsToClass{$THEME}{resume}\input{main.tex}"
    done
else
    echo "Error: neither latexmk nor pdflatex was found. Install a LaTeX distribution (see README.md)."
    exit 1
fi

cp "$OUTDIR/$OUTPUT.pdf" output/
echo "Done! output/$OUTPUT.pdf"
