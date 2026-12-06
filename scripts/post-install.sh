#!/usr/bin/env bash
# Nachbereitung nach dem ersten Start: Uhrzeit synchronisieren und WLAN verbinden.
# Nutzt `echo_service` aus dem Image (laut Upstream-Doku). Nicht als Skript getestet;
# bei uns wurden Uhrzeit per `adb shell date -s ...` und WLAN am Bildschirm gesetzt.
#
# Aufruf:  WIFI_SSID='Mein WLAN' WIFI_PASSWORD='DEIN-WLAN-PASSWORT' ./post-install.sh
# Das Passwort gehört NICHT ins Repo. Setze es nur in der Shell-Umgebung.
set -euo pipefail

ADB="${ADB:-adb}"
: "${WIFI_SSID:?WIFI_SSID setzen}"
: "${WIFI_PASSWORD:?WIFI_PASSWORD setzen}"

"$ADB" wait-for-device
until [ "$("$ADB" shell getprop sys.boot_completed | tr -d '\r')" = "1" ]; do sleep 2; done

tz="$(timedatectl show -p Timezone --value 2>/dev/null || echo Europe/Berlin)"
"$ADB" shell echo_service time sync "$(date +%s)" "$tz"

# Doppelte Anführungszeichen außen: adb shell würde sonst Leerzeichen im Namen/Passwort aufteilen.
"$ADB" shell "echo_service wifi connect '$WIFI_SSID' '$WIFI_PASSWORD'"
"$ADB" shell echo_service wifi
echo "Als Nächstes: Kiosk Satellite installiert sich selbst (adb logcat -s ks-install)."
