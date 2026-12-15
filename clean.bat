@echo off
rem Dcv - Windows launcher. Deletes build files.  clean.bat --full  also deletes the PDFs.
if /i "%~1"=="--full" (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0clean.ps1" -Full
) else (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0clean.ps1"
    pause
)
exit /b %ERRORLEVEL%
