# Dcv - build one PDF per theme declared in resume-themes.sty (Windows PowerShell).
$ErrorActionPreference = "Stop"
Set-Location -LiteralPath $PSScriptRoot

$themes = Select-String -Path "resume-themes.sty" -Pattern '^\\DeclareOption\{(theme-[^}]+)\}' |
    ForEach-Object { $_.Matches[0].Groups[1].Value }

foreach ($theme in $themes) {
    & "$PSScriptRoot\build.ps1" $theme
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
Write-Host "All themes built in output\" -ForegroundColor Green
