#!/usr/bin/env bash
# Builds wkOscilloscope.dll (32 bit) with mingw-w64; MinHook is compiled in statically.
set -euo pipefail
cd "$(dirname "$0")"
MH=${MINHOOK_DIR:-minhook}   # MinHook source tree (https://github.com/TsudaKageyu/minhook)
CXX=i686-w64-mingw32-g++
CC=i686-w64-mingw32-gcc
FLAGS="-O2 -Wall -I$MH/include -I$MH/src"
rm -rf build && mkdir -p build
for c in buffer hook trampoline; do $CC $FLAGS -c "$MH/src/$c.c" -o "build/mh_$c.o"; done
$CC $FLAGS -c "$MH/src/hde/hde32.c" -o build/mh_hde32.o
$CXX $FLAGS -std=c++20 -c src/wkOscilloscope.cpp -o build/wkOscilloscope.o
$CXX -shared -o build/wkOscilloscope.dll build/*.o -static -static-libgcc -static-libstdc++ -Wl,--kill-at -s
ls -la build/wkOscilloscope.dll
