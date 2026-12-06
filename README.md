# Echo Show 8 (2. Gen) als Home-Assistant-Panel

Erfahrungsbericht und Schritt-für-Schritt-Anleitung (Deutsch): Amazon Echo Show 8 der 2. Generation (Modell `A8H3N2`, Codename `athena`) entsperren, Fire OS durch LineageOS 18.1 mit Kiosk Satellite ersetzen und als Touch-Dashboard und Sprach-Satellit in Home Assistant nutzen. Der Entsperr-Schritt läuft über einen **SystemRescue-Linux-USB-Stick**, weil er unter Windows bei `sending METAMETA` hängen blieb.

> Dieses Repo enthält **keine** Software der Upstream-Projekte, nur Anleitung, Checklisten und Hilfsskripte. Die eigentliche Arbeit machen [R0rt1z2](https://github.com/R0rt1z2) (Unlock, TWRP) und [jxlarrea](https://github.com/jxlarrea) (LineageOS-Image, Kiosk Satellite). Credits siehe [docs/credits.md](docs/credits.md).

## English summary

A German-language, field-tested walkthrough for turning a second-hand **Echo Show 8 (2nd gen, `A8H3N2`, `athena`)** into a local Home Assistant touch panel and voice satellite. Flow: keep the device offline → unlock the bootloader with R0rt1z2's `saiyaku-athena v1.1.1` (installs TWRP 3.7.0_9-0) → flash jxlarrea's *Kiosk Satellite Edition* of LineageOS 18.1 (release `athena-2026.12.1`) from TWRP → set up Kiosk Satellite (remote admin on port `2324`) and connect it to Home Assistant.
The unlock hung at `sending METAMETA` on Windows (serial-port handling); booting a **SystemRescue** live USB stick and running the same package from Linux worked on the first clean attempt. The repo documents the pitfalls we hit (USB cable/port, GRUB keyboard layout, Windows refusing to open the flash zip, disk space on `/sdcard`, `https` vs `http` for the Home Assistant URL, autocorrect mangling a pasted token) and adds a few small helper scripts. It contains no upstream binaries. **Use at your own risk: unlocking can brick the device and voids any warranty.**

## Warnung: Risiko und Garantie

- Der Unlock schreibt Bootloader/Preloader. **Ein Fehler kann das Gerät dauerhaft unbrauchbar machen** (Brick). Du machst alles auf eigene Verantwortung.
- Garantie und Amazon-Funktionen (Alexa, Fire OS) sind danach weg. Das ist nicht rückgängig zu machen.
- Der Unlock funktioniert nur mit Fire-OS-Versionen, die im Upstream-Thread gelistet sind. **Nicht ins WLAN gehen**, bevor der Unlock fertig ist, sonst lädt das Gerät ein Update, das die Lücke schließen kann.
- Die Anleitung ist ein Erfahrungsbericht von **einem** Gerät. Maßgeblich sind immer die aktuellen Upstream-Anleitungen (Links unten).

## Was am Ende läuft

- Echo Show 8 (2. Gen) mit LineageOS 18.1 (Android 11) und Kiosk Satellite als Vollbild-Dashboard.
- Lokaler Sprach-Satellit für Home Assistant (Wake-Word-Engine `vsWakeWord`).
- Fernverwaltung im Browser über `http://<IP-DER-ECHO>:2324`.
- Alles lokal, keine Amazon-Cloud.

## Überblick in 6 Schritten

| # | Schritt | Dokument |
|---|---------|----------|
| 1 | Vorbereiten: Gerät offline lassen, Dateien und Werkzeuge besorgen | [docs/01-vorbereitung.md](docs/01-vorbereitung.md) |
| 2 | Linux-USB-Stick (SystemRescue) vorbereiten und davon booten | [docs/02-usb-stick-systemrescue.md](docs/02-usb-stick-systemrescue.md) |
| 3 | Bootloader entsperren mit `saiyaku-athena` (TWRP landet auf dem Gerät) | [docs/03-unlock-saiyaku.md](docs/03-unlock-saiyaku.md) |
| 4 | LineageOS „Kiosk Satellite Edition“ über TWRP installieren | [docs/04-rom-installieren.md](docs/04-rom-installieren.md) |
| 5 | Erster Start, Uhrzeit, WLAN, Kiosk Satellite einrichten | [docs/05-kiosk-satellite-einrichten.md](docs/05-kiosk-satellite-einrichten.md) |
| 6 | In Home Assistant einbinden | [docs/06-home-assistant.md](docs/06-home-assistant.md) |

Bei Problemen: [docs/troubleshooting.md](docs/troubleshooting.md). Eine ausdruckbare Kurzfassung steht in [CHECKLISTE.md](CHECKLISTE.md).

## Getestete Konfiguration (ein Gerät)

| Was | Wert |
|-----|------|
| Gerät | Amazon Echo Show 8 (2. Gen, 2021), Modell `A8H3N2`, Codename `athena`, gebraucht gekauft |
| Fire OS vorher | 7.5.7.1 (PS7571/5131) |
| Unlock | `saiyaku-athena` v1.1.1 (R0rt1z2), ausgeführt von einem SystemRescue-USB-Stick |
| Recovery | TWRP 3.7.0_9-0 (vom Unlock installiert) |
| ROM | Kiosk Satellite Edition LineageOS 18.1, Release `athena-2026.12.1` (jxlarrea) |
| Verwaltung | Kiosk-Satellite-Fernverwaltung auf Port 2324 |
| Home Assistant | Eigenes Gerät im LAN, per `http` erreichbar (kein HTTPS) |
| Stand | Läuft seit 5./6. Dezember 2026 (laut Autor) |

## Ordner

```
docs/       Anleitung in Schritten, Troubleshooting, Credits
scripts/    kleine Hilfsskripte (Prüfsumme, Flash, Nachbereitung)
CHECKLISTE.md
TODO.md     offene Punkte dieses Repos
```

## Skripte

- [`scripts/verify-checksum.sh`](scripts/verify-checksum.sh): SHA-256 der Release-Datei gegen den Wert von der Release-Seite prüfen.
- [`scripts/flash-rom.sh`](scripts/flash-rom.sh): die adb-Befehle aus Schritt 4 mit Sicherheitsabfrage (Linux/macOS/SystemRescue).
- [`scripts/flash-rom.ps1`](scripts/flash-rom.ps1): dasselbe für Windows/PowerShell.
- [`scripts/go.sh.example`](scripts/go.sh.example): Beispiel für ein Startskript auf dem Linux-Stick (nur Vorlage, nicht der bei uns verwendete Stand).
- [`scripts/post-install.sh`](scripts/post-install.sh): Uhrzeit setzen und WLAN verbinden per `echo_service` (laut Upstream-Doku).

> Die Skripte fassen nur die dokumentierten `adb`-Befehle zusammen. Sie wurden in dieser Form nicht als Skript getestet, die Einzelbefehle schon. Lies sie, bevor du sie startest.

## Lizenz und Haftung

Eigene Texte und Skripte: MIT, siehe [LICENSE](LICENSE). Die verlinkten Upstream-Projekte haben **eigene Lizenzen** (Kiosk Satellite zum Beispiel steht unter CC BY-NC-ND 4.0). Dieses Repo kopiert deren Inhalte nicht, es verlinkt nur. Keine Gewähr, keine Haftung für beschädigte Geräte.

Kein offizielles Amazon-, Home-Assistant- oder Upstream-Projekt. Alle Marken gehören ihren Inhabern.
