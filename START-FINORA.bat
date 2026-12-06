@echo off
cd /d "%~dp0"
echo Starting Finora AI...
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed or is not added to PATH.
  echo Install Node.js LTS from https://nodejs.org/ and reopen this window.
  pause
  exit /b 1
)
start "Finora AI" http://localhost:3000
node server.js
pause
