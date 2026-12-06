# Troubleshooting

| Symptom | Ursache / Lösung (bei uns erlebt, sofern nicht anders angegeben) |
|---------|--------------------------------------------------------------------|
| Unlock-Skript steht bei **„Waiting for device“** | Der Laptop sieht den Echo noch nicht im Preloader-Modus. `lsusb`: erscheint `Lab126 Inc. Alexa` (`1949:01C1`), sind Kabel und Port ok, und das Gerät ist im normalen Modus. Skript neu starten, bei „Waiting for device“ Netzteil kurz ziehen und wieder einstecken, Micro-USB direkt am Laptop (kein Hub), USB-2-Port bevorzugen. |
| **`adb devices` zeigt nichts** | Beim Unlock normal, er läuft über die serielle MediaTek-Schnittstelle, nicht über adb. adb brauchst du erst in TWRP/Android. |
| Unlock hängt unter **Windows** bei `sending METAMETA` | Reproduzierbar bei uns. Mit Linux-Live-Stick wiederholen (Doku 02). Zusätzlich: nur **eine** Skript-Instanz laufen lassen (`PermissionError(13)` am COM-Port). |
| Fehler beim **Start des Skripts** unter Linux (Modul `serial` fehlt) | `pyserial` nachinstallieren (`pacman -Sy python-pyserial` oder `pip install pyserial`), braucht Internet. |
| Stick taucht **nicht** im Boot-Menü auf | Anderen USB-Port, Stick neu schreiben, im BIOS USB-Boot an / Secure Boot aus. Erster Stick war bei uns defekt. |
| GRUB zeigt nur `grub>` | `configfile (hd0,msdos1)/boot/grub/grub.cfg` (US-Tastatur, `/` liegt auf der deutschen `-`-Taste). |
| Im Live-System liegt `/` und `-` falsch | `setkmap` und `de` wählen. |
| ROM-ZIP lässt sich unter Windows nicht öffnen | Normal. Nicht entpacken. |
| **ZIP kommt mit 1 Byte an** | Download/Transfer fehlgeschlagen. Neu laden, Größe und SHA-256 prüfen. |
| `adb push` → „No space left“ | ZIP liegt schon (evtl. zweimal) auf `/sdcard`. `adb shell rm -f /sdcard/update.zip`, dann einmal pushen. |
| TWRP `install` bricht mit Fehler ab | **Nicht rebooten.** Ausgabe notieren, TWRP-Version prüfen (`3.7.0_9-0`), im Image-Repo nach Issues suchen. |
| Nach Flash startet Android nicht | TWRP erneut starten (Lautstärke hoch beim Einstecken), ZIP neu installieren. Der Unlock bleibt erhalten (laut Upstream-Doku). |
| Kiosk Satellite lädt nicht | WLAN prüfen, `adb logcat -s ks-install`, `adb reboot`. Notfalls APK manuell installieren (Upstream-Doku). |
| Home Assistant lässt sich im Assistenten nicht verbinden | `http` statt `https` nutzen, wenn HA kein TLS hat, IP-Erreichbarkeit vom Laptop testen, Token prüfen. |
| Eingabefeld frisst Zeichen / Token landet mehrfach | Autokorrektur am Gerät ausschalten, Eingabe im Browser über Port 2324 machen. |
| Bildschirm geht nie aus | Bildschirmschoner in Kiosk Satellite aktivieren, Geräteadministrator-Recht geben oder „Schwarzen Bildschirm verwenden“. |

Fragen zum Unlock gehören in den Upstream-Thread (XDA), Fragen zum Image in die Issues des Image-Repos. Bitte immer mit vollständigem Log und Fire-OS-Version.
