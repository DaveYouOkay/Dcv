#!/bin/bash

# Allow 1 or 2 arguments
if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    echo "Usage: ./build.sh <theme-name> [output-filename]"
    echo "Example: ./build.sh theme-light"
    echo "         ./build.sh theme-light CV_Bezin_David_2026_Light"
    exit 1
fi

THEME=$1

# Provide a default output name if the second argument is empty
if [ -z "$2" ]; then
    # Extract the theme name by removing the "theme-" prefix (e.g., "theme-light" -> "light")
    THEME_SUFFIX=${THEME#theme-}
    # Capitalize the first letter for the filename (e.g., "light" -> "Light")
    THEME_SUFFIX="$(tr '[:lower:]' '[:upper:]' <<< ${THEME_SUFFIX:0:1})${THEME_SUFFIX:1}"
    
    OUTPUT="CV_BEZIN_David_2026_${THEME_SUFFIX}"
else
    OUTPUT=$2
fi

OUTDIR="build"

echo "Building $OUTPUT.pdf with $THEME..."

# Ensure the build directory exists
mkdir -p "$OUTDIR"

# Run pdflatex and route all outputs to the build directory
latexmk -pdf -interaction=nonstopmode -outdir="$OUTDIR" -jobname="$OUTPUT" -usepretex="\PassOptionsToClass{$THEME}{resume}" main.tex

# Optional: Copy the PDF back to the root folder for easy access
# Ensure output directory exists
mkdir -p output
cp "$OUTDIR/$OUTPUT.pdf" ./output/

echo "Done! The PDF is available as $OUTPUT.pdf"