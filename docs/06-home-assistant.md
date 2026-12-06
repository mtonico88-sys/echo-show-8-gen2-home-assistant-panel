# 6. Einbindung in Home Assistant

1. In Home Assistant: *Einstellungen → Geräte & Dienste*. Der Echo wird als **entdeckt** angeboten, **Konfigurieren** wählen. Falls nicht: *Integration hinzufügen* und der Anleitung folgen (Upstream: Das Gerät erscheint „under Settings > Devices & services, where it shows up as discovered“).
2. Danach hast du unter anderem:
   - die Sprach-Satelliten-Entitäten (Aktivierungswort, Assist-Pipeline-Auswahl),
   - eine **Firmware-Update-Entität** für das Image und ein **Update für Kiosk Satellite** selbst.
3. **Assist:** Richte in Home Assistant eine Assist-Pipeline mit lokaler Spracherkennung ein (bei uns lief bereits eine lokale Pipeline für andere Satelliten). Wähle diese für den Echo.
4. **Fernverwaltung** später jederzeit über `http://<IP-DER-ECHO>:2324`: Dashboard wechseln, Bildschirmschoner, Wake Word, Updates (*About → System*), Export der Konfiguration (sinnvoll vor Image-Updates).

## Netzwerk-Hinweise

- Nur im Heimnetz freigeben. Port 2324 und Home Assistant gehören nicht ins Internet.
- Vergib dem Echo im Router eine **feste IP** (DHCP-Reservierung), dann bleibt die Adresse der Fernverwaltung stabil.

## Was ist mit dem Echo-Lautsprecher?

Der Echo kann auch Musik abspielen (Home Assistant nutzt ihn dann als Media Player). Das haben wir mit dem Show 8 noch nicht dokumentiert, siehe [TODO.md](../TODO.md).
