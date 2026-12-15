@echo off
rem Dcv - Windows launcher. Builds every theme into the output folder.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build-all.ps1"
if "%~1"=="" pause
exit /b %ERRORLEVEL%
