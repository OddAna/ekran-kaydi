#!/bin/sh
# Geliştirici ototesti (yalnız debug derlemesi): menüye tıklamadan "Kaydı Başlat" yolunu uçtan uca koşar.
# Kullanım: sh scripts/ototest.sh ["0:baslat,6:durdur,8:cik"]
set -eu
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

swift build >/dev/null
BIN="$(swift build --show-bin-path)/EkranKaydi"

EKRANKAYDI_OTOTEST="${1:-0:baslat,6:durdur,8:cik}" "$BIN"
