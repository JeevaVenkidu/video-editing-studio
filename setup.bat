@echo off
setlocal enabledelayedexpansion
title Video Editing Studio - Windows Setup

echo ============================================
echo   Video Editing Studio - Dependency Setup
echo ============================================
echo.

:: Check for winget
where winget >nul 2>&1
if errorlevel 1 (
    echo [ERROR] winget is not available on this system.
    echo Please install FFmpeg, Node.js ^(v22+ LTS^), and Python 3.12 manually.
    echo See README.md for download links.
    pause
    exit /b 1
)

echo [1/4] Installing FFmpeg, Node.js LTS, and Python 3.12 via winget...
echo.

where ffmpeg >nul 2>&1
if errorlevel 1 (
    echo Installing FFmpeg...
    winget install -e --id Gyan.FFmpeg --accept-package-agreements --accept-source-agreements
) else (
    echo FFmpeg is already installed.
)

where node >nul 2>&1
if errorlevel 1 (
    echo Installing Node.js LTS...
    winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
) else (
    echo Node.js is already installed.
)

py -3.12 --version >nul 2>&1
if errorlevel 1 (
    echo Installing Python 3.12...
    winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements
) else (
    echo Python 3.12 is already installed.
)

echo.
echo [2/4] Refreshing PATH environment variable...
for /f "usebackq delims=" %%P in (`powershell -NoProfile -Command "[System.Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [System.Environment]::GetEnvironmentVariable('Path','User')"`) do set "PATH=%%P"

echo.
echo [3/4] Installing HyperFrames ^(global npm package^)...
call npm.cmd install -g hyperframes
if errorlevel 1 (
    echo [ERROR] Failed to install HyperFrames. Try restarting your terminal and running: npm install -g hyperframes
    pause
    exit /b 1
)

echo.
echo [4/4] Installing Whisper and Edge TTS ^(Python packages^)...
py -3.12 -m pip install --upgrade openai-whisper edge-tts
if errorlevel 1 (
    echo [ERROR] Failed to install Python packages. Try running: py -3.12 -m pip install openai-whisper edge-tts
    pause
    exit /b 1
)

echo.
echo ============================================
echo   Verifying Installation
echo ============================================
ffmpeg -version | findstr /B "ffmpeg version"
for /f "delims=" %%V in ('node --version') do echo Node.js: %%V
for /f "delims=" %%V in ('call hyperframes.cmd --version') do echo HyperFrames: %%V
py -3.12 -m whisper --help >nul 2>&1 && echo Whisper: OK || echo Whisper: FAILED
py -3.12 -m edge_tts --help >nul 2>&1 && echo Edge TTS: OK || echo Edge TTS: FAILED

echo.
echo Setup complete! Restart any open terminals/editors to pick up PATH changes.
pause
