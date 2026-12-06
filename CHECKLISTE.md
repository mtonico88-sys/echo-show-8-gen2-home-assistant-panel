# Checkliste (ausdrucken oder abhaken)

**Vorher**
- [ ] Gerät ist Echo Show 8 **2. Gen** (`A8H3N2`)
- [ ] Gerät war **nie im WLAN** (und bleibt es bis nach dem Unlock)
- [ ] Fire-OS-Version steht auf der Upstream-Liste
- [ ] Micro-USB-**Datenkabel**, kein Hub
- [ ] `saiyaku-athena-v1.1.1.zip` (XDA-Konto) geladen
- [ ] ROM-ZIP `athena-…` geladen, **SHA-256 geprüft**, nicht entpackt
- [ ] SystemRescue-Stick gebaut, bootet, `saiyaku-athena` darauf
- [ ] Lies den Haftungsausschluss. Ich akzeptiere das Brick-Risiko.

**Unlock**
- [ ] Vom Stick gebootet, `setkmap` → `de`
- [ ] Echo: Netzteil + USB-Datenkabel am Laptop
- [ ] Skript starten, `YES`, bei „Waiting for device“ Netzteil neu stecken
- [ ] Skript durchlaufen lassen, **nichts abziehen**
- [ ] TWRP erscheint (3.7.0_9-0)

**ROM**
- [ ] `adb devices` zeigt `recovery`
- [ ] `adb shell twrp wipe cache` / `wipe data`
- [ ] **Einmal** `adb push … /sdcard/update.zip`
- [ ] `adb shell twrp install /sdcard/update.zip` ohne Fehler
- [ ] `adb shell rm /sdcard/update.zip`, `adb reboot`
- [ ] USB-Debugging am Gerät erlaubt

**Danach**
- [ ] Uhrzeit gesetzt, WLAN (5 GHz) verbunden
- [ ] Kiosk Satellite installiert und offen
- [ ] Assistent: Admin-Passwort, HA-URL (`http`?), Token, Dashboard, Wake Word
- [ ] In Home Assistant als Gerät hinzugefügt
- [ ] Bildschirmschoner und Display-Aus eingestellt
- [ ] Feste IP im Router
