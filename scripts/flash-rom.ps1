# Installiert die Kiosk-Satellite-Edition-ZIP über TWRP (Windows/PowerShell).
# ACHTUNG: löscht Cache und Daten des Echo. Voraussetzung: Echo in TWRP 3.7.0_9-0, USB-Datenkabel.
# Aufruf:  .\flash-rom.ps1 -Zip C:\pfad\rom.zip [-Adb C:\pfad\zu\adb.exe]
# Nicht als Skript getestet; die Einzelbefehle entsprechen der Upstream-Anleitung.
param(
  [Parameter(Mandatory = $true)][string]$Zip,
  [string]$Adb = "adb"
)
$ErrorActionPreference = "Stop"

if (-not (Test-Path $Zip)) { throw "Datei nicht gefunden: $Zip" }

& $Adb devices -l
$devices = & $Adb devices
if ($devices -notmatch "recovery") { throw "Kein Gerät im Modus 'recovery'. Echo in TWRP starten." }

$twrp = (& $Adb shell getprop ro.twrp.version).Trim()
Write-Host "TWRP-Version: $twrp"
if ($twrp -ne "3.7.0_9-0") { throw "Erwartet 3.7.0_9-0. Abbruch." }

$answer = Read-Host "Cache und Daten werden gelöscht, dann wird $Zip installiert. Zum Fortfahren JA eintippen"
if ($answer -ne "JA") { Write-Host "Abgebrochen."; exit 1 }

& $Adb shell twrp wipe cache
& $Adb shell twrp wipe data
& $Adb shell rm -f /sdcard/update.zip
& $Adb push $Zip /sdcard/update.zip
& $Adb shell ls -l /sdcard/update.zip

& $Adb shell twrp install /sdcard/update.zip
$ok = Read-Host "Ausgabe oben fehlerfrei (kein 'assert failed')? JA zum Aufräumen und Neustart"
if ($ok -eq "JA") {
  & $Adb shell rm /sdcard/update.zip
  & $Adb reboot
  Write-Host "Neustart. Erster Start dauert ca. 90 Sekunden. USB-Debugging am Display erlauben."
} else {
  Write-Host "Nicht neu gestartet. TWRP läuft noch."
}
