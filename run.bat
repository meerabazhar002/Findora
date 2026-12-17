@echo off
REM run.bat - starts Findora and opens the website (shared file)
cd /d "%~dp0"
if not exist findora.exe (
  echo findora.exe was not found. Double-click build.bat first.
  pause & exit /b 1
)
echo Starting Findora. KEEP THIS WINDOW OPEN. Close it to stop the server.
start "" cmd /c "timeout /t 2 >nul & start http://localhost:8080"
findora.exe
echo.
echo Findora stopped. If you saw an error above, read it first.
pause
