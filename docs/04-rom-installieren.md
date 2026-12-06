# 4. ROM installieren (LineageOS Kiosk Satellite Edition)

Offizielle Anleitung des Image-Autors (maßgeblich): <https://github.com/jxlarrea/lineageos-echo-kiosk-satellite/blob/main/docs/echo-show-8-2nd-gen.md>

Voraussetzung: Das Gerät ist entsperrt und läuft mit **TWRP 3.7.0_9-0** (Schritt 3). Das Image braucht genau diese TWRP-Version, `adb shell getprop ro.twrp.version` in TWRP muss `3.7.0_9-0` ausgeben.

> **Datenverlust.** Dieser Schritt löscht den Echo (Fire OS, Alexa, alle Daten auf dem Gerät). Der Unlock bleibt erhalten.

## Datei besorgen und prüfen

1. Release-Seite öffnen: <https://github.com/jxlarrea/lineageos-echo-kiosk-satellite/releases?q=athena>. Das Release mit **Echo Show 8 (2nd gen)** und der höchsten Version nehmen.
2. Bei uns: Tag `athena-2026.12.1`, Datei `lineageos-echo-kiosk-satellite-2026.12.1-athena.zip`, **523 MB** (547 938 585 Bytes), SHA-256:

   ```
   d6164038d21ba555770c39f241765a835faa2700e4bfb60f3989e31bedb0d770
   ```

   Bei einem neueren Release gilt der Wert von der Release-Seite. Prüfen mit [`scripts/verify-checksum.sh`](../scripts/verify-checksum.sh) oder `sha256sum datei.zip` (Linux/macOS) bzw. `Get-FileHash datei.zip` (PowerShell).
3. **Die ZIP nicht entpacken.** Wenn Windows sie als „leer“ anzeigt oder „Zugriff verweigert“ meldet: das ist normal, es ist ein Android-Installationspaket. TWRP installiert die **unveränderte** ZIP. Wer sie entpackt (wir haben es versehentlich getan), sieht `META-INF`, `boot`, `system.new.dat.br`, `system.transfer.list` usw. und darf davon **nichts einzeln flashen**.

## In TWRP installieren

1. Echo in TWRP bringen (Netzteil ab, **Lautstärke hoch** halten, Netzteil rein) und per Micro-USB an den Rechner.
2. `adb devices` muss eine Zeile mit `recovery` zeigen. Das adb aus dem saiyaku-Paket genügt (`bin/adb/windows/adb.exe` bzw. `bin/adb/linux/adb`).
3. Die vier Befehle **einzeln** nacheinander (laut Upstream-Anleitung; `<image>.zip` ist deine Datei):

   ```
   adb shell twrp wipe cache
   adb shell twrp wipe data
   adb push <image>.zip /sdcard/update.zip
   adb shell twrp install /sdcard/update.zip
   ```

   Die ZIP geht nach `/sdcard`, weil sie größer ist als der Speicher, den TWRP für `/tmp` nutzt. `wipe data` lässt `/sdcard` unberührt.
4. In TWRP sieht man unter *Install* nur Speicher **auf dem Echo** (`/sdcard`), nicht den Desktop des Laptops. Die Datei muss also zuerst per `adb push` hinüber.
5. Während `install` läuft: Kabel und Strom dranlassen, nichts antippen. In der Ausgabe steht das Ziel (bei uns `lineage_athena` / `2026.12.1`).
6. Bei einer Fehlermeldung oder `assert failed`: **nicht rebooten**. TWRP läuft noch, es ist nichts verloren. Fehlermeldung notieren, im Upstream-Repo prüfen.
7. Wenn kein Fehler kam: ZIP vom Gerät löschen und neu starten:

   ```
   adb shell rm /sdcard/update.zip
   adb reboot
   ```

Der erste Start dauert etwa anderthalb Minuten. Dann fragt Android am Display, ob **USB-Debugging** erlaubt werden soll: „Immer von diesem Computer zulassen“ anhaken und „Zulassen“.

## Stolperstellen (bei uns passiert)

- **Datei doppelt gepusht → „kein Platz“.** Wir hatten die 523-MB-ZIP zweimal auf `/sdcard` (unter zwei Namen). Der zweite Push scheiterte mangels Platz. Lösung: `adb shell rm -f /sdcard/update.zip` (und die andere Kopie), dann **einmal** pushen. Prüfen mit `adb shell ls -l /sdcard/update.zip`, die Größe muss der Dateigröße entsprechen.
- **Zwei Befehle in einer Zeile** zusammengeklebt (Copy/Paste): der zweite lief ins Leere. Befehle einzeln eingeben und Enter drücken.
- **Download unvollständig:** Bei uns kam der erste Übertragungsversuch auf den Windows-Rechner als Datei mit 1 Byte an. Immer Größe **und** Prüfsumme kontrollieren.
- **TWRP zeigt den Windows-Desktop nicht.** Siehe oben (adb push nötig).

Weiter: [05-kiosk-satellite-einrichten.md](05-kiosk-satellite-einrichten.md)
