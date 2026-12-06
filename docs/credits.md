# Credits und Quellen

Dieses Repo dokumentiert nur, was andere gebaut haben. Bitte unterstütze die Upstream-Projekte (Sterne, Issues mit sauberen Logs, ggf. Spenden).

| Projekt | Wer | Wofür | Link |
|---------|-----|-------|------|
| `saiyaku-athena` (Unlock, TWRP) | R0rt1z2 (XDA: Rortiz2) | Bootloader-Unlock und TWRP für den Echo Show 8 2. Gen | XDA-Thread: <https://xdaforums.com/t/unlock-root-twrp-unbrick-amazon-echo-show-8-2nd-gen-2021-athena.4804958/> · GitHub-Profil: <https://github.com/R0rt1z2> |
| LineageOS Kiosk Satellite Edition für Echo-Geräte | jxlarrea | LineageOS-18.1-Image `athena`, Releases | <https://github.com/jxlarrea/lineageos-echo-kiosk-satellite> |
| Install-Guide Echo Show 8 (2. Gen) | jxlarrea | Offizielle Schritte fürs Image | <https://github.com/jxlarrea/lineageos-echo-kiosk-satellite/blob/main/docs/echo-show-8-2nd-gen.md> |
| Unlock-Guide (Image-Repo) | jxlarrea | Hinweise zu saiyaku und TWRP | <https://github.com/jxlarrea/lineageos-echo-kiosk-satellite/blob/main/docs/unlocking.md> |
| Kiosk Satellite | jxlarrea | Home-Assistant-Kiosk und Sprach-Satellit | <https://github.com/jxlarrea/kiosk-satellite> · Doku: <https://kiosksatellite.com/docs/echo-show-8-2nd-gen/> |
| SystemRescue | SystemRescue-Team | Linux-Live-System für den USB-Stick | <https://www.system-rescue.org/> |
| Home Assistant | Open Home Foundation und Community | Smarthome-Zentrale | <https://www.home-assistant.io/> |
| TECHO5 (alternativer Weg, nicht von uns genutzt) | HuskerMinion | Alternative Software für `athena` nach dem Unlock | <https://github.com/HuskerMinion/techo5> |

## Lizenzhinweise

- **Kiosk Satellite** steht laut dessen `LICENSE` unter *Creative Commons Attribution-NonCommercial-NoDerivatives 4.0*. Wir verteilen es nicht und ändern es nicht.
- **LineageOS-Image, saiyaku-athena, TWRP**: Lizenz und Weitergabe bitte direkt im jeweiligen Upstream-Repo bzw. XDA-Thread prüfen. Wir verteilen **keine** Binärdateien. Die `saiyaku-athena`-ZIP gibt es laut Autor nur über den XDA-Thread (Konto nötig).
- Die Anleitung hier ist eigener Text. Wo Befehle aus den Upstream-Anleitungen stammen (z. B. `adb shell twrp install`), sind sie die dort dokumentierten Standardbefehle.

## Wie diese Anleitung entstand

Der Ablauf stammt aus dem tatsächlichen Einrichten eines gebrauchten Geräts am 4.–6. Dezember 2026, begleitet von einem Grok-Bot-Assistenten. Der Assistent hat die Dokumentation recherchiert, den Boot-Stick vorbereitet, die Release-Datei heruntergeladen und per Prüfsumme verifiziert und beim Einrichten von Kiosk Satellite geholfen. Alle riskanten Schritte (YES beim Unlock, Flashen) hat der Mensch selbst ausgelöst.
