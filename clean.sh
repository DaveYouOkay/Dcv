#!/usr/bin/env bash
# Dcv — remove build files. Use --full to also delete the PDFs in output/.
set -eu
cd "$(dirname "$0")"

if [ "${1:-}" = "--full" ]; then
    echo "Cleaning build artifacts and output PDFs..."
    rm -rf build output
else
    echo "Cleaning build artifacts..."
    rm -rf build
fi
echo "Done."
