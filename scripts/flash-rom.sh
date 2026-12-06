#!/usr/bin/env bash
# Installiert die Kiosk-Satellite-Edition-ZIP über TWRP (Schritt 4 der Anleitung).
# ACHTUNG: löscht Cache und Daten des Echo (Fire OS/Alexa-Daten sind danach weg).
# Voraussetzung: Echo läuft in TWRP 3.7.0_9-0, per USB-Datenkabel am Rechner, `adb` im PATH
# oder per Variable ADB gesetzt (z. B. ADB=/pfad/zu/saiyaku-athena/bin/adb/linux/adb).
#
# Aufruf: ./flash-rom.sh <rom.zip>
#
# Nicht als Skript getestet; die Einzelbefehle entsprechen der Upstream-Anleitung.
set -euo pipefail

ADB="${ADB:-adb}"
ZIP="${1:-}"

if [ -z "$ZIP" ] || [ ! -f "$ZIP" ]; then
  echo "Aufruf: $0 <rom.zip>   (die ZIP NICHT entpacken)" >&2
  exit 2
fi

echo "Geräte:"
"$ADB" devices -l
if ! "$ADB" devices | grep -qw recovery; then
  echo "Kein Gerät im Modus 'recovery' gefunden. Echo in TWRP starten (Lautstärke hoch beim Einstecken des Netzteils)." >&2
  exit 1
fi

twrp_version="$("$ADB" shell getprop ro.twrp.version | tr -d '\r')"
echo "TWRP-Version: $twrp_version"
if [ "$twrp_version" != "3.7.0_9-0" ]; then
  echo "Erwartet 3.7.0_9-0. Abbruch. Siehe Upstream-Anleitung (twrp.md)." >&2
  exit 1
fi

echo
echo "Das Skript löscht jetzt Cache und Daten und installiert: $ZIP"
read -r -p "Zum Fortfahren JA eintippen: " answer
[ "$answer" = "JA" ] || { echo "Abgebrochen."; exit 1; }

"$ADB" shell twrp wipe cache
"$ADB" shell twrp wipe data
"$ADB" shell rm -f /sdcard/update.zip
"$ADB" push "$ZIP" /sdcard/update.zip
echo "Größe auf dem Gerät:"
"$ADB" shell ls -l /sdcard/update.zip

echo "Installiere ..."
if "$ADB" shell twrp install /sdcard/update.zip; then
  echo "Installation ohne Fehlermeldung beendet. Prüfe die Ausgabe oben auf 'assert failed' oder Fehler."
  read -r -p "Ausgabe war fehlerfrei? JA zum Aufräumen und Neustart: " ok
  if [ "$ok" = "JA" ]; then
    "$ADB" shell rm /sdcard/update.zip
    "$ADB" reboot
    echo "Neustart. Erster Start dauert ca. 90 Sekunden. USB-Debugging am Display erlauben."
  else
    echo "Nicht neu gestartet. TWRP läuft noch."
  fi
else
  echo "Installation meldete einen Fehler. NICHT neu starten. TWRP läuft noch." >&2
  exit 1
fi
