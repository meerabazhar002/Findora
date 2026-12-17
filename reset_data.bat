@echo off
REM reset_data.bat - DELETES the database and all uploaded photos, so Findora starts fresh with the
REM sample data on the next run. Use it before a demo or after changing config\settings.txt.
cd /d "%~dp0"
echo This will DELETE data\findora.db and all uploaded photos.
set /p answer=Type YES to continue: 
if /i not "%answer%"=="YES" ( echo Cancelled. & pause & exit /b 0 )
if exist data\findora.db del /q data\findora.db
if exist data\uploads\*.* del /q data\uploads\*.*
echo Done. The next start of Findora creates a fresh database.
pause
