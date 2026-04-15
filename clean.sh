# Exit if any command fails or if we try to use an unset variable
set -eu

# Define directories (easier to change later)
BUILD_DIR="build"
OUTPUT_DIR="output"

if [ "${1:-}" = "--full" ]; then
    echo "Cleaning build artifacts and output PDFs..."
    rm -rf "$BUILD_DIR" "$OUTPUT_DIR"
else
    echo "Cleaning build artifacts..."
    rm -rf "$BUILD_DIR"
fi

echo "Done."