#!/usr/bin/env bash
# Prüft die SHA-256-Summe einer Datei gegen den erwarteten Wert.
# Aufruf: ./verify-checksum.sh <datei.zip> <erwartete-sha256>
# Den erwarteten Wert nimmst du von der Release-Seite des Upstream-Projekts.
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Aufruf: $0 <datei> <erwartete-sha256>" >&2
  exit 2
fi

file="$1"
expected="$(echo "$2" | tr 'A-F' 'a-f')"

if [ ! -f "$file" ]; then
  echo "Datei nicht gefunden: $file" >&2
  exit 2
fi

if command -v sha256sum >/dev/null 2>&1; then
  actual="$(sha256sum "$file" | cut -d' ' -f1)"
elif command -v shasum >/dev/null 2>&1; then
  actual="$(shasum -a 256 "$file" | cut -d' ' -f1)"
else
  echo "Weder sha256sum noch shasum gefunden." >&2
  exit 2
fi

echo "Datei:    $file"
echo "Größe:    $(wc -c < "$file") Bytes"
echo "Erwartet: $expected"
echo "Ist:      $actual"

if [ "$actual" = "$expected" ]; then
  echo "OK: Prüfsumme stimmt."
else
  echo "FEHLER: Prüfsumme stimmt NICHT. Datei nicht flashen, neu herunterladen." >&2
  exit 1
fi
