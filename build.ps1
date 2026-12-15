# Dcv - build the resume PDF with one theme (Windows PowerShell).
#
# Usage: .\build.ps1 [theme-name] [output-name] [-Open]
#   .\build.ps1                        -> theme-light, output\CV_<Last>_<First>_Light.pdf
#   .\build.ps1 theme-sakura
#   .\build.ps1 sakura MyResume -Open  -> output\MyResume.pdf, then opens it
param(
    [string]$Theme = "theme-light",
    [string]$Output = "",
    [switch]$Open
)
$ErrorActionPreference = "Stop"
Set-Location -LiteralPath $PSScriptRoot

if (-not $Theme.StartsWith("theme-")) { $Theme = "theme-$Theme" }   # "sakura" also works

$themes = Select-String -Path "resume-themes.sty" -Pattern '^\\DeclareOption\{(theme-[^}]+)\}' |
    ForEach-Object { $_.Matches[0].Groups[1].Value }
if ($themes -notcontains $Theme) {
    Write-Host "Unknown theme '$Theme'. Available themes:" -ForegroundColor Red
    $themes | ForEach-Object { Write-Host "  $_" }
    exit 1
}

# Read a single-line \newcommand{\cvXxx}{value} from main.tex, made filename-safe
function Read-Field([string]$name) {
    $m = Select-String -Path "main.tex" -Pattern ('^\\newcommand\{\\' + $name + '\}\{([^}]*)\}') |
        Select-Object -First 1
    if (-not $m) { return "" }
    return ($m.Matches[0].Groups[1].Value -replace '\s+', '_' -replace '[^A-Za-z0-9_-]', '')
}

if ($Output -eq "") {
    $suffix = $Theme.Substring(6)
    $suffix = $suffix.Substring(0, 1).ToUpper() + $suffix.Substring(1)
    $Output = (@("CV", (Read-Field "cvLastName"), (Read-Field "cvFirstName"), $suffix) |
        Where-Object { $_ -ne "" }) -join "_"
}

if (-not (Get-Command pdflatex -ErrorAction SilentlyContinue)) {
    Write-Host "Error: pdflatex was not found. Install MiKTeX or TeX Live (see README.md)," -ForegroundColor Red
    Write-Host "then open a NEW terminal so the PATH is refreshed." -ForegroundColor Red
    exit 1
}

New-Item -ItemType Directory -Force -Path "build", "output" | Out-Null
Write-Host "Building $Output.pdf with $Theme..." -ForegroundColor Cyan

# Two passes so the TikZ header (overlay positions) settles.
foreach ($pass in 1, 2) {
    & pdflatex -interaction=nonstopmode -halt-on-error -output-directory=build `
        "-jobname=$Output" "\PassOptionsToClass{$Theme}{resume}\input{main.tex}"
    if ($LASTEXITCODE -ne 0) {
        Write-Host "LaTeX failed. See build\$Output.log for details." -ForegroundColor Red
        exit 1
    }
}

Copy-Item -Force "build\$Output.pdf" "output\"
Write-Host "Done! output\$Output.pdf" -ForegroundColor Green
if ($Open) { Invoke-Item "output\$Output.pdf" }
