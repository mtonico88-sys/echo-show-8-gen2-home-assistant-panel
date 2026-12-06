# 3. Bootloader entsperren mit saiyaku-athena

> **Brick-Risiko.** Das Paket schreibt Bootloader/Preloader und Recovery. Bei einem Fehler kann das Gerät unbrauchbar werden. Lies vorher den ganzen ersten Beitrag im XDA-Thread. Wenn du unsicher bist: stopp.

Quelle und Hauptanleitung: <https://xdaforums.com/t/unlock-root-twrp-unbrick-amazon-echo-show-8-2nd-gen-2021-athena.4804958/> (R0rt1z2). Das Folgende ist unsere Erfahrung beim Ablauf unter Linux.

## Ablauf laut Upstream (Kurzfassung)

1. Paket entpacken, in dem Ordner ein Terminal öffnen.
2. Unter Linux/macOS `./meta-step.sh` starten (unter Linux ggf. mit `sudo`), unter Windows `meta-step.bat`.
3. Das Skript zeigt einen Haftungsausschluss. Lesen, dann **`YES`** tippen.
4. **Erst das Micro-USB-Kabel** an den Echo stecken, **dann das Netzteil**. Beim Booten stellt das Gerät eine serielle Schnittstelle bereit, mit der das Skript spricht.
5. Warten, nichts abziehen. Es kann mehrere Minuten und mehrere Anläufe dauern.
6. Am Ende startet das Gerät in **TWRP**.

## Wie es bei uns lief (Linux-Stick)

Auf dem Live-Stick haben wir den Unlock mit `bash /run/archiso/bootmnt/go.sh` gestartet. Wie diese Datei genau aussah, ist nicht dokumentiert. [`scripts/go.sh.example`](../scripts/go.sh.example) ist nur ein **Beispiel** für so einen Wrapper, nicht der verwendete Stand. Gleichwertig ist, das Upstream-Skript `./meta-step.sh` direkt im entpackten Paket zu starten.

1. Echo: Netzteil dran, **Micro-USB-Datenkabel direkt an den Laptop**.
2. Skript starten, Hinweis lesen, `YES` tippen.
3. Das Skript stand bei **„Waiting for device“**. In dem Moment sieht der Laptop den Echo noch nicht im richtigen Modus.
4. Prüfen, ob der Laptop den Echo überhaupt sieht:

   ```
   lsusb
   ```

   Bei uns erschien `ID 1949:01C1 Lab126 Inc. Alexa`. Das heißt: **Kabel und Port sind ok**, das Gerät meldet sich aber im normalen Alexa-Modus. Der Unlock läuft **nicht über adb/fastboot**, deshalb zeigt `adb devices` hier nichts (und das ist kein Fehler). Der Unlock-Modus (MediaTek BROM/Preloader, Vendor-ID `0e8d`) existiert nur wenige Sekunden direkt nach dem Einschalten.
5. Skript neu starten bis „Waiting for device“ dasteht, dann **Netzteil am Echo abziehen und neu einstecken** (und ggf. das USB-Kabel), damit das Skript das kurze Preloader-Fenster erwischt.
6. Danach erschienen die erwarteten Zeilen (Wortlaut sinngemäß): `Found port`, `Preloader ready, sending METAMETA`, `Connected to meta_tst`, `Load stage1`, `Load stage2` und danach läuft das Skript selbstständig durch. Auf dem Echo steht dabei „META mode“, das Display bleibt dunkel oder zeigt kaum etwas.
7. **Nichts anfassen, nichts abziehen.** Das Skript flasht Bootloader, TWRP und startet das Gerät am Ende in die Recovery neu.

Anders als unter Windows hing das Skript unter Linux nicht an `sending METAMETA`.

## TWRP ist da

Auf dem Echo erscheint TWRP (3.7.0_9-0). Der erste Bildschirm fragt, ob die Systempartition schreibbar sein soll („Unmodified System Partition – Keep System Read only?“). Wir haben „Swipe to Allow Modifications“ gewählt. Danach das TWRP-Hauptmenü (Install, Backup, Mount, Advanced, Wipe, Restore, Settings, Reboot).

- **Auf keinen Fall jetzt Wipe antippen.**
- Das Paket enthält **kein** weiteres Boot-Image zum Flashen. Der Ablauf endet hier. Was du in TWRP installierst, ist erst die ROM aus Schritt 4.
- Wir haben einmal „Reboot → System“ gemacht, um zu sehen, ob das Gerät sauber startet (Amazon-Einrichtung erscheint). **WLAN ausgelassen, keine Sprache bestätigt**, dann weiter mit der ROM.

TWRP erreichst du später so: Netzteil abziehen, **Lautstärke hoch** halten, Netzteil einstecken und halten, bis TWRP da ist. Oder `adb reboot recovery`. (Laut Upstream-Doku des Images startet **Lautstärke runter** beim Einstecken den Fastboot-Modus.)

## Was uns Zeit gekostet hat

- **Windows-Versuch:** Siehe [01-vorbereitung.md](01-vorbereitung.md). Reproduzierbarer Hänger bei `sending METAMETA`.
- **Zwei Skript-Instanzen** gleichzeitig führten zu `PermissionError(13)` am COM-Port. Vor jedem neuen Versuch das alte Fenster schließen.
- Die Fire-OS-Version weicht eventuell von der erwarteten ab. Das Skript meldet sie selbst. Wenn sie nicht zur Upstream-Liste passt, stopp und im XDA-Thread nachfragen.

Weiter: [04-rom-installieren.md](04-rom-installieren.md)
