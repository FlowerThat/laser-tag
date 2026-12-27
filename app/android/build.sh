#!/bin/bash
# Собирает APK без Gradle. Нужны Java и Android SDK (переменная ANDROID_HOME)
set -e
cd "$(dirname "$0")"; ROOT=$(cd ../.. && pwd); W=$(mktemp -d); OUT="$ROOT/dist"; mkdir -p "$OUT" "$W/assets/game" "$W/cls"
BT=$(ls -d "$ANDROID_HOME"/build-tools/3* | sort -V | tail -1); JAR=$(ls "$ANDROID_HOME"/platforms/android-3[4-9]/android.jar | sort -V | head -1)
cp "$ROOT/play/index.html" "$ROOT/play/handjet.woff2" "$W/assets/game/"
"$BT/aapt2" compile --dir res -o "$W/res.zip"
"$BT/aapt2" link -o "$W/a.apk" -I "$JAR" --manifest AndroidManifest.xml -A "$W/assets" "$W/res.zip"
javac -nowarn -source 8 -target 8 -classpath "$JAR" -d "$W/cls" src/ua/lasertag/MainActivity.java 2>/dev/null
"$BT/d8" --release --lib "$JAR" --min-api 24 --output "$W" $(find "$W/cls" -name '*.class')
(cd "$W" && zip -q a.apk classes.dex); "$BT/zipalign" -f 4 "$W/a.apk" "$W/b.apk"
# ключ открытый и учебный: нужен, чтобы новая версия ставилась поверх старой
"$BT/apksigner" sign --ks debug.keystore --ks-pass pass:android --out "$OUT/LaserTag-Android.apk" "$W/b.apk"
"$BT/apksigner" verify "$OUT/LaserTag-Android.apk" && ls -la "$OUT/LaserTag-Android.apk"
