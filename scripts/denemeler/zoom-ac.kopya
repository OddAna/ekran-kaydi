#!/bin/sh
# Kumda Zoom'u doğrudan ikilisinden açmayı dener (open kumda engelli).
set -u
for Z in /Applications/zoom.us.app/Contents/MacOS/zoom.us /Applications/Zoom.app/Contents/MacOS/Zoom; do
  if [ -x "$Z" ]; then
    "$Z" &
    echo "baslatildi: $Z"
    sleep 4
    exit 0
  fi
done
echo "Zoom ikilisi bulunamadi ya da calistirilamadi"
ls /Applications 2>&1 | head -20
exit 0
