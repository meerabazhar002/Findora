@echo off
REM ============================================================================
REM build.bat - compiles Findora into findora.exe        (shared file)
REM Needs: g++ (MinGW-w64, GCC 9 or newer) in the PATH, and third_party\sqlite\sqlite3.c
REM        (run setup_sqlite.bat once, or follow README.md, section 5).
REM ============================================================================
cd /d "%~dp0"
where g++ >nul 2>nul
if errorlevel 1 (
  echo ERROR: g++ was not found. Install MinGW-w64 and add its "bin" folder to PATH ^(README.md, section 5^).
  pause & exit /b 1
)
if not exist third_party\sqlite\sqlite3.c (
  echo ERROR: third_party\sqlite\sqlite3.c is missing. Double-click setup_sqlite.bat first ^(or see README.md^).
  pause & exit /b 1
)
if not exist build mkdir build
if not exist build\sqlite3.o (
  echo Compiling SQLite ^(only the first time, about 1 minute^)...
  gcc -O2 -DSQLITE_THREADSAFE=0 -DSQLITE_OMIT_LOAD_EXTENSION -c third_party\sqlite\sqlite3.c -o build\sqlite3.o
  if errorlevel 1 ( echo ERROR: SQLite could not be compiled. & pause & exit /b 1 )
)
echo Compiling Findora...
g++ -std=c++17 -O2 -Wall -Isrc -Ithird_party\sqlite src\admin_module.cpp src\auth_module.cpp src\claims_module.cpp src\crypto.cpp src\database.cpp src\db_items.cpp src\found_module.cpp src\home_module.cpp src\lost_module.cpp src\main.cpp src\match_module.cpp src\notification_module.cpp src\search_module.cpp src\server.cpp src\upload.cpp src\utils.cpp src\websocket.cpp build\sqlite3.o -o findora.exe -lws2_32 -static
if errorlevel 1 (
  echo.
  echo ERROR: the build failed. Read the FIRST error message above ^(file name and line number^).
  pause & exit /b 1
)
echo.
echo SUCCESS: findora.exe was created. Now double-click run.bat
pause
