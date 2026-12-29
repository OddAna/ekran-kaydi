#!/bin/sh
# Kaydı menüye tıklamadan başlatıp 8 saniye sonra durdurur (kumda uçtan uca deneme).
# Kullanım: betik 'Mini Apps/ekran-kaydi/scripts/kayit-basla-dene.sh'
set -u
BIN="$(cd "$(dirname "$0")/.." && pwd)/dist/Ekran Kaydı.app/Contents/MacOS/EkranKaydi"
"$BIN" --kayit-basla &
PID=$!
sleep 8
kill "$PID" 2>/dev/null
wait "$PID" 2>/dev/null
exit 0
