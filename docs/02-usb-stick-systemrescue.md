# 2. Linux-USB-Stick mit SystemRescue

Ziel: Ein Linux-Live-System, das **direkt** auf die USB-Anschlüsse des Laptops zugreift. Dein Windows (oder macOS) bleibt unverändert, der Laptop bootet nur einmal vom Stick.

Warum nicht WSL2 oder eine virtuelle Maschine? Der Echo wechselt beim Unlock in Sekundenbruchteilen den USB-Modus (Preloader → META → ADB). Bei einer VM oder WSL hängt der USB-Zugriff weiter am Windows-Treiber, und bei jedem Wechsel wird das Gerät der VM wieder entzogen.

## Stick vorbereiten

1. **Stick prüfen.** Taucht er im Dateimanager bzw. unter `lsblk` auf? Bei uns war der erste Stick defekt (Windows sah gar kein Laufwerk, auch nicht an einem anderen Port). Ein zweiter Stick mit knapp 4 GB reichte.
2. **SystemRescue-ISO** von <https://www.system-rescue.org/> laden und die Prüfsumme der Download-Seite vergleichen.
3. **Stick beschreiben** nach der aktuellen SystemRescue-Anleitung „Bootable USB“. Übliche Wege sind **Rufus** (Windows), **`dd`** (Linux/macOS) oder **Ventoy**. Welches Werkzeug bei uns verwendet wurde, ist nicht dokumentiert. **Der Stick wird komplett gelöscht.** Pass auf, dass du das richtige Laufwerk wählst, und lass die interne Festplatte in Ruhe.
4. **`saiyaku-athena` auf den Stick legen**, so dass du es später im Live-System erreichst. Ein mögliches Layout: entpacktes Paket z. B. unter `unlock/saiyaku-athena/`, erreichbar nach dem Booten etwa unter `/run/archiso/bootmnt/unlock/saiyaku-athena/`. Ein **Beispiel**-Startskript, das ins Paketverzeichnis wechselt und `meta-step.sh` startet, liegt in [`scripts/go.sh.example`](../scripts/go.sh.example) — das ist keine Kopie eines bei uns verwendeten Skripts. Du kannst das Upstream-Skript `meta-step.sh` auch direkt starten.

> Unser erster Schreibversuch erzeugte einen Stick, bei dem GRUB nur ein winziges Dateisystem fand („tarfs, 10 KiB“). Wir mussten den Stick neu beschreiben. Wenn dein Stick im Boot-Menü nicht auftaucht oder GRUB nur eine Eingabeaufforderung zeigt: neu schreiben, anderen USB-Port probieren, nicht tagelang debuggen.

## Vom Stick booten

Unser Laptop ist ein Fujitsu-Windows-Laptop: **F12** öffnet das Boot-Menü, **F2** das BIOS. Bei anderen Marken ist es oft `Esc`, `F10`, `F9` oder `Entf`.

- Taste **mehrfach kurz antippen** (etwa einmal pro Sekunde), nicht gedrückt halten.
- Stick im Boot-Menü auswählen (Eintrag mit „USB“ oder „UEFI: …“).
- Taucht der Stick nicht auf: im BIOS (F2) USB-Boot aktivieren, ggf. Secure Boot ausschalten. Stick direkt in einen Port am Laptop stecken, nicht über Hub oder Adapter.
- **Der Echo hängt dabei noch nicht am USB.** Stick-Port und Echo-Port sollten verschiedene Buchsen sein.

### Falls GRUB nur `grub>` zeigt

Bei uns startete GRUB ohne Menü. Der Stick wurde aber erkannt (`(hd0,msdos1)`), und dieser Befehl lud das Menü:

```
configfile (hd0,msdos1)/boot/grub/grub.cfg
```

Achtung, **GRUB nutzt eine US-Tastaturbelegung**. Der Schrägstrich `/` liegt auf einer deutschen Tastatur auf der Taste rechts neben dem Punkt (dort wo `-` und `_` stehen), ohne Shift. Danach den ersten Menüeintrag starten.

### Im Live-System

1. Es erscheint eine Shell mit `#`-Prompt, du bist schon `root`.
2. Deutsche Tastatur einstellen (damit `/` und `-` normal liegen):

   ```
   setkmap
   ```

   Dort `de` wählen und mit Enter bestätigen.
3. Das Paket ist erreichbar? Den Pfad prüfen, unter dem du es auf den Stick gelegt hast, zum Beispiel:

   ```
   ls /run/archiso/bootmnt/unlock/saiyaku-athena
   ```

4. Falls `pyserial` fehlt (Fehlermeldung beim Start des Skripts): `pacman -Sy python-pyserial` oder `pip install pyserial`. Beides braucht Internet im Live-System. Bei uns war alles Nötige schon an Bord, ob das für jedes SystemRescue-Release gilt, ist nicht geprüft.

Weiter: [03-unlock-saiyaku.md](03-unlock-saiyaku.md)
