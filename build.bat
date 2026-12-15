@echo off
rem Dcv - Windows launcher. Double-click to build the default theme and open the PDF,
rem or run from a terminal:  build.bat theme-sakura [output-name]
if "%~1"=="" (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1" -Open
    pause
) else (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1" %*
)
exit /b %ERRORLEVEL%
