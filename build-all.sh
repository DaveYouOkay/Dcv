#!/usr/bin/env bash
# Dcv — build one PDF per theme declared in resume-themes.sty.
set -eu
cd "$(dirname "$0")"

for theme in $(sed -n 's/^\\DeclareOption{\(theme-[^}]*\)}.*/\1/p' resume-themes.sty); do
    ./build.sh "$theme"
done
echo "All themes built in output/"
