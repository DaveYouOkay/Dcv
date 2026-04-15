#!/bin/bash
THEMES=("theme-light" "theme-midnight" "theme-plum" "theme-amethyst" "theme-orchid" "theme-slate" "theme-sakura" "theme-ivory" "theme-nordic" "theme-edgerunner" "theme-virtua" "theme-frost" "theme-emerald" "theme-aegean")


for theme in "${THEMES[@]}"; do
    ./build.sh "$theme"
done