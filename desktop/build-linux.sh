#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir "$work/AppDir"
cp AppRun maidensoul.desktop "$work/AppDir/"
cp maidensoul.png "$work/AppDir/maidensoul.png"
chmod +x "$work/AppDir/AppRun"
ln -s maidensoul.png "$work/AppDir/.DirIcon"
mksquashfs "$work/AppDir" "$work/fs" -noappend -all-root -comp gzip -processors 2
if [ -z "${RUNTIME:-}" ]; then
    RUNTIME="$work/runtime"
    curl -fsSL https://github.com/AppImage/type2-runtime/releases/download/continuous/runtime-x86_64 -o "$RUNTIME"
    echo "617aa77314d57c8b8e4fae9c3f0b35af7b30d5529cb69e98f64f92510ed98a46  $RUNTIME" | sha256sum -c -
fi
cat "$RUNTIME" "$work/fs" > Maidensoul-23.0.0.AppImage
chmod +x Maidensoul-23.0.0.AppImage
