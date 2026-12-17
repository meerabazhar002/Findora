@echo off
REM setup_sqlite.bat - downloads the official SQLite source files ONCE (needs internet).
REM It puts sqlite3.c and sqlite3.h into third_party\sqlite. (Not tested by us on Windows:
REM if it fails, download the "amalgamation" ZIP manually from sqlite.org/download.html, see README.md.)
cd /d "%~dp0"
if not exist third_party\sqlite mkdir third_party\sqlite
set URL=https://www.sqlite.org/2024/sqlite-amalgamation-3450100.zip
echo Downloading SQLite 3.45.1 ...
powershell -NoProfile -Command "try {{ Invoke-WebRequest -Uri '%URL%' -OutFile 'sqlite.zip' -UseBasicParsing }} catch {{ exit 1 }}"
if errorlevel 1 ( echo Download failed. Please download the ZIP manually ^(README.md, section 5^). & pause & exit /b 1 )
powershell -NoProfile -Command "Expand-Archive -Force sqlite.zip -DestinationPath sqlite_tmp"
copy /y sqlite_tmp\sqlite-amalgamation-3450100\sqlite3.c third_party\sqlite\ >nul
copy /y sqlite_tmp\sqlite-amalgamation-3450100\sqlite3.h third_party\sqlite\ >nul
rmdir /s /q sqlite_tmp
del sqlite.zip
if exist third_party\sqlite\sqlite3.c ( echo SUCCESS: SQLite is ready. Now double-click build.bat ) else ( echo Something went wrong. See README.md. )
pause
