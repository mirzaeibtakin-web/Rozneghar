@echo off
setlocal
cd /d "%~dp0"
if not exist "package.json" (
  echo Project files were not found. Extract the full ZIP first.
  pause
  exit /b 1
)
where node >nul 2>&1
if errorlevel 1 (
  echo Node.js was not found. Install Node.js 24 once, then run this file again.
  pause
  exit /b 1
)
where npm.cmd >nul 2>&1
if errorlevel 1 (
  echo npm.cmd was not found. Repair your Node.js installation.
  pause
  exit /b 1
)
if not exist "node_modules\.bin\next.cmd" (
  echo Installing project dependencies for the first time...
  call npm.cmd install --no-audit --no-fund
  if errorlevel 1 (
    echo Installation failed. Check the error above.
    pause
    exit /b 1
  )
)
echo Starting Rooznegar at http://localhost:3000
call npm.cmd run dev
if errorlevel 1 (
  echo The application stopped with an error. Check the message above.
  pause
  exit /b 1
)
endlocal
