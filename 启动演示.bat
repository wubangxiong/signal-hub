@echo off
setlocal
title Signal Hub Demo
cd /d "%~dp0"

rem 1) 在作者本机（仓库外存在 start-project.ps1）时：走完整演示（数据铺满 -> 自动重演网页 -> 弹二维码）
set "DRIVER=%~dp0..\..\start-project.ps1"
if exist "%DRIVER%" (
  where pwsh >nul 2>nul
  if errorlevel 1 (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%DRIVER%" -Preset "dashboard"
  ) else (
    pwsh -NoProfile -ExecutionPolicy Bypass -File "%DRIVER%" -Preset "dashboard"
  )
  exit /b
)

rem 2) 别人下载的独立包：只起本地静态服务，打开页面演示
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
