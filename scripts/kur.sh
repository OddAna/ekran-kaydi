#!/bin/sh
# Ekran Kaydı'nı bu bilgisayara kurar: dist/'teki derlenmiş kopyayı Uygulamalar'a taşır.
# Kullanım: scripts/kur.sh
set -e
SRC="$(cd "$(dirname "$0")/.." && pwd)/dist/Ekran Kaydı.app"
DST="/Applications/Ekran Kaydı.app"
if [ ! -d "$SRC" ]; then echo "yok: $SRC (önce scripts/build-app.sh)"; exit 1; fi
if [ -d "$DST" ]; then
  echo "eski kopya var, değiştiriliyor: $DST"
  osascript -e 'if application id "app.ekrankaydi.menubar" is running then tell application id "app.ekrankaydi.menubar" to quit' >/dev/null 2>&1 || true
  sleep 2
  rm -rf "$DST" || { echo "silinemedi: $DST"; exit 1; }
fi
ditto "$SRC" "$DST" || { echo "kopyalanamadı: $DST"; exit 1; }
echo "kuruldu: $DST"
codesign -dv "$DST" 2>&1 | sed -n '1,3p'
