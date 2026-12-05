@echo off
setlocal
title Signal Hub Demo
where pwsh >nul 2>nul
if errorlevel 1 (
  powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\..\start-project.ps1" -Preset "dashboard"
) else (
  pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\..\start-project.ps1" -Preset "dashboard"
)
echo.
echo Demo finished. QR shows after the rebuild.
timeout /t 5 >nul