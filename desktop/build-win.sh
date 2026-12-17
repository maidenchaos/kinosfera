#!/bin/sh
set -eu
cd "$(dirname "$0")"
convert maidensoul.png -define icon:auto-resize=128,64,48,32,16 maidensoul.ico
zig rc /fo icon.res windows.rc
zig cc -target x86_64-windows-gnu -Os -s -Wl,--subsystem,windows windows.c icon.res -lshell32 -luser32 -o Maidensoul-23.0.0.exe
