# TODO (offene Punkte)

Diese Punkte sind in den Quellen nicht belegt oder nicht getestet. Vor Veröffentlichung klären oder streichen.

- [x] **Stick-Bau.** Das genaue Schreibwerkzeug ist unbekannt. Die Anleitung beschreibt den Stick allgemein (Rufus, `dd` oder Ventoy) und kennzeichnet `scripts/go.sh.example` nur als Beispiel, nicht als verwendeten Stand.
- [ ] **pyserial im Live-System.** War `python-pyserial` in SystemRescue schon enthalten oder Teil des Pakets? Welche SystemRescue-Version wurde genutzt?
- [x] **Fire-OS-Version.** Ausgangsversion ist **Fire OS 7.5.7.1 (PS7571/5131)**. Die frühere Angabe 7.5.7.0 ist keine eigene, bestätigte Version und wurde entfernt. Ob genau dieser Build auf der Upstream-Liste (FTVDB) steht, bleibt beim Start selbst zu prüfen.
- [ ] **Wie genau wurde der erste Reboot nach TWRP bewertet?** Reboot → System (Amazon-Einrichtung) wurde laut Verlauf gemacht, WLAN ausgelassen. Bestätigen.
- [ ] **Fotos/Screenshots** (ohne IPs, Seriennummern, MAC-Adressen) ergänzen: lsusb-Ausgabe, TWRP-Startbild, Kiosk-Satellite-Assistent.
- [ ] **Welches Dashboard** läuft am Ende (Mushroom, Bubble oder anderes)? Ist das Display-Aus wie beschrieben aktiv?
- [ ] **Sprachsteuerung:** läuft der Sprach-Satellit mit der lokalen Assist-Pipeline sauber? Welche Pipeline (lokal), welche Wake-Word-Engine bleibt?
- [ ] **Lautsprecher/Musik** (Music Assistant o. Ä.) mit dem Show 8 testen und dokumentieren.
- [ ] **Lizenz der Upstream-Projekte** (`saiyaku-athena`, LineageOS-Image-Repo) prüfen und in `docs/credits.md` ergänzen. Das Image-Repo hatte unter `main/LICENSE` keine Datei.
- [ ] **Skripte testen** (`scripts/*`), bevor sie beworben werden.
- [x] **Copyright** in `LICENSE`: mtonico88-sys (kein Klarname).
- [ ] Repo-Beschreibung/Topics auf GitHub: `echo-show-8`, `home-assistant`, `lineageos`, `kiosk`, `athena`.
