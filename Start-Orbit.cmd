@echo off
setlocal
cd /d "%~dp0"
if exist local-settings.cmd call local-settings.cmd
where node >nul 2>nul || goto :nonode
if not exist node_modules call npm install || goto :failed
if not exist .venv call npm run setup:engine || goto :failed
echo Starting Orbit. Open http://localhost:3000 when ready.
echo Keep this window open while using the app. Press Ctrl+C to stop.
call npm run dev:full
pause
exit /b

:nonode
echo Orbit needs Node.js 22.13 or newer. Install it from https://nodejs.org and start this again.
pause
exit /b 1

:failed
echo Setting up did not work. The reason is written above. Python 3.10 or newer is needed too.
pause
exit /b 1
