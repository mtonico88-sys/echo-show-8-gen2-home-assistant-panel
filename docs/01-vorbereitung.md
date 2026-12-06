# 1. Vorbereitung

## Wichtigste Regel: Gerät nicht ins WLAN

Das Gerät kommt (z. B. gebraucht) mit Fire OS. **Verbinde es bis nach dem Unlock nicht mit dem WLAN und wähle auch keine Sprache aus.** Mit Internet kann Fire OS sich selbst aktualisieren, und neuere Versionen können den Unlock-Weg schließen. Fire OS lässt sich nicht zurückstufen.

Bei uns: Das Gerät hing nur am Netzteil und per USB am Laptop und zeigte die Sprachauswahl („Select Device Language“). Das reicht.

## Gerät prüfen

- Muss ein **Echo Show 8 der 2. Generation (2021), Modell `A8H3N2`, Codename `athena`** sein. Die 1. Generation (2019) hat einen anderen Weg und ein anderes Image.
- Der Show hat **keinen Akku und keinen Einschaltknopf**. „Ausschalten“ heißt: Netzteil abziehen. Das Micro-USB-Kabel dient nur den Daten.
- Fire-OS-Version: Vor dem Einrichten lässt sie sich ohne WLAN kaum ablesen. Unser Gerät meldete der Unlock-Ablauf als **Fire OS 7.5.7.1 (PS7571/5131)**. Der Upstream-Thread verweist auf eine Liste unterstützter Versionen (FTVDB) und sagt: *Was dort nicht steht, ist nicht unterstützt.* Prüfe das vor dem Start.

## Was du brauchst

| Ding | Hinweis |
|------|---------|
| Echo Show 8 (2. Gen) mit Netzteil | Offline lassen |
| **Micro-USB-Datenkabel** | Ein reines Ladekabel funktioniert nicht. Kein Hub, kein Splitter, direkt an den Laptop. Wenn möglich einen USB-2-Port (oft schwarz). |
| Laptop mit Linux-Boot-Möglichkeit | Wir booten ein Live-System vom USB-Stick, es wird nichts auf der Festplatte geändert. |
| USB-Stick ab 4 GB | Wird komplett gelöscht. Prüfe vorher, dass er überhaupt erkannt wird (bei uns war der erste Stick defekt). |
| Zweiter Rechner oder Internet | Zum Herunterladen der Dateien |
| Konto im XDA-Forum (kostenlos) | Die ZIP von `saiyaku-athena` hängt als Anhang im Thread |
| `adb` | Liegt im `saiyaku-athena`-Paket unter `bin/adb/…`. Alternativ Android platform-tools. |

## Dateien herunterladen

1. **`saiyaku-athena-v1.1.1.zip`** aus dem Anhang im XDA-Thread: <https://xdaforums.com/t/unlock-root-twrp-unbrick-amazon-echo-show-8-2nd-gen-2021-athena.4804958/>. Lies den ganzen ersten Beitrag.
2. **ROM-ZIP** von der Release-Seite: <https://github.com/jxlarrea/lineageos-echo-kiosk-satellite/releases?q=athena>. Nimm die Version, die als *Echo Show 8 (2nd gen)* mit dem Tag `athena-…` gekennzeichnet ist. Bei uns `athena-2026.12.1`, Datei `lineageos-echo-kiosk-satellite-2026.12.1-athena.zip` (ca. 523 MB). Prüfsumme siehe [04-rom-installieren.md](04-rom-installieren.md).
3. **SystemRescue-ISO** von <https://www.system-rescue.org/> (nur nötig, wenn du den Linux-Stick-Weg gehst, siehe nächstes Dokument).

> Die ROM-ZIP **nicht entpacken**. Das ist ein TWRP-Installationspaket. Windows meldet beim Öffnen „leer“ oder „Zugriff verweigert“, und das ist normal.

## Windows oder Linux?

Der Upstream-Thread beschreibt Linux und macOS als einfachsten Weg (dort sind laut Autor keine Treiber nötig, unter Linux ggf. `sudo` oder Mitgliedschaft in der Gruppe `dialout`). Unter Windows sind zusätzlich Python, der MediaTek-USB-Treiber und der Google-USB-Treiber nötig.

Unser Windows-Versuch kam mehrfach bis `sending METAMETA`, das Gerät zeigte „META mode“, und das Skript hing dann reproduzierbar an dieser Stelle (einmal zusätzlich `PermissionError(13, 'Zugriff verweigert')` am COM-Port, weil mehrere Instanzen liefen). Mit einem **Linux-Live-Stick** lief es durch. Empfehlung: Wenn du die Wahl hast, starte direkt mit Linux (macOS ist laut Thread ebenfalls möglich, hier nicht getestet).

Weiter: [02-usb-stick-systemrescue.md](02-usb-stick-systemrescue.md)
