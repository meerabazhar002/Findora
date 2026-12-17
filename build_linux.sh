#!/bin/sh
# build_linux.sh - OPTIONAL: build Findora on Linux/macOS (the team works on Windows; this is what we used for testing).
# Needs g++ (C++17) and third_party/sqlite/sqlite3.c + sqlite3.h, or the package libsqlite3-dev.
set -e
cd "$(dirname "$0")"
if [ -f third_party/sqlite/sqlite3.c ]; then
  [ -f /tmp/findora_sqlite3.o ] || gcc -O2 -DSQLITE_THREADSAFE=0 -DSQLITE_OMIT_LOAD_EXTENSION -c third_party/sqlite/sqlite3.c -o /tmp/findora_sqlite3.o
  g++ -std=c++17 -O2 -Wall -Isrc -Ithird_party/sqlite src/*.cpp /tmp/findora_sqlite3.o -o findora
else
  g++ -std=c++17 -O2 -Wall -Isrc src/*.cpp -lsqlite3 -o findora
fi
echo "Built ./findora - start it with ./findora and open http://localhost:8080"
