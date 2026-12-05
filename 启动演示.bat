@echo off
setlocal
title Signal Hub Demo
cd /d "%~dp0"
echo Starting local demo server, a browser window will open...
echo Close this window to stop.
if exist "%~dp0serve.ps1" (
  where pwsh >nul 2>nul
  if errorlevel 1 (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
  ) else (
    pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
  )
) else (
  start "" "%~dp0index.html"
)
