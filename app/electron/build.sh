#!/bin/bash
# Собирает программу: ./build.sh win  или  ./build.sh mac
set -e
cd "$(dirname "$0")"; ROOT=$(cd ../.. && pwd); W=$(mktemp -d); OUT="$ROOT/dist"; mkdir -p "$OUT" "$W/src/game"
cp main.js package.json "$W/src/"; cp "$ROOT/img/icon-512.png" "$W/src/icon.png"; cp "$ROOT/play/index.html" "$ROOT/play/handjet.woff2" "$W/src/game/"
P="npx --yes @electron/packager@18.3.6 $W/src LaserTag --electron-version=33.2.0 --out=$W/out --overwrite"
if [ "$1" = win ]; then
  $P --platform=win32 --arch=x64
  (cp icon.cjs "$W/" && cd "$W" && npm i --no-save resedit@1 >/dev/null 2>&1 && node icon.cjs "$W/out/LaserTag-win32-x64/LaserTag.exe" "$ROOT/img/LaserTag.ico") || echo "значок не поменялся, игра всё равно готова"
  G="$W/out/LaserTag-win32-x64"; find "$G/locales" -name '*.pak' ! -name 'ru.pak' ! -name 'uk.pak' ! -name 'en-US.pak' -delete
  makensis -V2 -DSRC="$G" -DOUT="$OUT/LaserTag-Setup.exe" -DICO="$ROOT/img/LaserTag.ico" setup.nsi
else
  I="$W/i.iconset"; mkdir "$I"; for z in 16 32 128 256 512; do sips -z $z $z "$ROOT/img/icon-512.png" --out "$I/icon_${z}x${z}.png" >/dev/null; done; iconutil -c icns "$I" -o "$W/icon.icns"
  for a in arm64 x64; do
    $P --platform=darwin --arch=$a --icon="$W/icon.icns" --app-bundle-id=ua.lasertag.game
    A="$W/out/LaserTag-darwin-$a/LaserTag.app"; N=Intel; [ $a = arm64 ] && N=M
    codesign --force --deep -s - "$A"; ditto -c -k --keepParent "$A" "$OUT/LaserTag-Mac-$N.zip"
  done
fi
