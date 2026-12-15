# Dcv - remove build files. Use -Full to also delete the PDFs in output\.
param([switch]$Full)
$ErrorActionPreference = "Stop"
Set-Location -LiteralPath $PSScriptRoot

if ($Full) {
    Write-Host "Cleaning build artifacts and output PDFs..."
    Remove-Item -Recurse -Force -ErrorAction SilentlyContinue "build", "output"
} else {
    Write-Host "Cleaning build artifacts..."
    Remove-Item -Recurse -Force -ErrorAction SilentlyContinue "build"
}
Write-Host "Done."
