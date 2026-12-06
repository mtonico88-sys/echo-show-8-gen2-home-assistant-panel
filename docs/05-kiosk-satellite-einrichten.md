# 5. Erster Start, Uhrzeit, WLAN, Kiosk Satellite

Offizielle Doku: <https://kiosksatellite.com/docs/echo-show-8-2nd-gen/> und die Image-Anleitung (Abschnitt „After installing“) <https://github.com/jxlarrea/lineageos-echo-kiosk-satellite/blob/main/docs/echo-show-8-2nd-gen.md>.

## Uhrzeit

Ohne Netz kennt das Gerät die Zeit nicht richtig (bei uns zeigte die Uhr anfangs Unsinn). Zwei Wege:

- Per adb von deinem Rechner. Bei uns: `adb shell date -s "JJJJ-MM-TT HH:MM:SS"` (Zeitzone Europe/Berlin und Netzwerkzeit waren danach an). Der Weg aus der Upstream-Doku ist `adb shell echo_service time sync …`, siehe [`scripts/post-install.sh`](../scripts/post-install.sh).
- Sobald das Gerät online ist, holt Android die Zeit selbst.

## WLAN

- Bei uns über den Bildschirm: *Einstellungen → Network & internet → Internet*.
- Alternativ per adb: `adb shell "echo_service wifi connect '<SSID>' '<PASSWORT>'"`. Die doppelten Anführungszeichen außen sind wichtig. Sonderzeichen wie `!` oder `$` brauchen Sorgfalt, siehe Upstream-Doku.
- **Nimm 5 GHz**, wenn dein Router getrennte Netze anbietet. Auf 2,4 GHz konkurrieren Bluetooth und WLAN um Sendezeit.

## Kiosk Satellite installiert sich selbst

Sobald das Gerät online ist, lädt das Image die aktuelle Kiosk-Satellite-Version herunter, installiert sie, gibt ihr alle Rechte und macht sie zur Home-App. Dauert ein paar Minuten. Fortschritt per `adb logcat -s ks-install` (Zeilen `downloading`, `installed Kiosk Satellite`, `permissions granted`). Bei `download failed` hilft `adb reboot`.

Das Gerät nennt sich im Router `echo-show-8-g2-ks-<letzte 3 Zeichen der Seriennummer>`, Android meldet es als *Echo Show 8 2nd Gen (KS)*.

## Einrichtungsassistent

Er läuft am Bildschirm **oder** im Browser deines Laptops unter `http://<IP-DER-ECHO>:2324`. Die IP findest du im Router oder per `adb shell echo_service wifi`. Der Assistent fragt:

1. **Admin-Passwort** der Fernverwaltung. Gib ein langes, eigenes Passwort ein und lege es in deinem Passwortmanager ab, nicht im Chat und nicht im Repo.
2. **Home-Assistant-Verbindung:** URL und ein **Long-Lived Access Token** (in Home Assistant unter deinem Profil → Sicherheit → „Langlebige Zugriffstokens“).
   - Die URL muss zu deinem Setup passen. Bei uns läuft Home Assistant **nur per `http`** (`http://<HA-IP>:8123`, auch `http://homeassistant.local:8123` ging). Mit `https://…` schlug die Verbindung fehl. Das war unser erster Fehler.
   - Home Assistant muss vom Echo im LAN erreichbar sein. Auf dem Laptop vorher im Browser testen.
3. **Dashboard:** Der Assistent listet die Dashboards deiner Home-Assistant-Instanz. Für Touch eignen sich übersichtliche Kachel-Dashboards mit großen Flächen (z. B. mit Mushroom- oder Bubble-Karten). Das Dashboard lässt sich später in der Fernverwaltung wechseln.
4. **Voice Satellite / Wake Word.** Zur Wahl standen `vsWakeWord`, `microWakeWord` und `openWakeWord`. Wir haben `vsWakeWord` (Voreinstellung, vom Autor für Wand-Tablets gebaut) behalten. Details: <https://github.com/jxlarrea/voice-satellite-card-integration/blob/main/docs/wake-word.md> und <https://github.com/jxlarrea/kiosk-satellite/blob/main/docs/voice-satellite.md>. Amazons eigene Engine erscheint nur, wenn man selbst Dateien nach `/data/pryon` legt, und ist nicht im Image enthalten.

### Token einfügen: was schiefging

Wir wollten den Token vom Laptop per `adb shell input text` ins Feld am Echo schicken. Das Feld bekam ihn **dreimal**, und die Tastatur-Autokorrektur löschte eingetippte Zeichen sofort wieder. Was half: Rechtschreibprüfung und Vorschläge am Gerät ausschalten (`adb shell settings put secure spell_checker_enabled 0`, `adb shell settings put secure show_suggestion_strip 0`), Feld leeren, Token **einmal** einfügen. Einfacher dürfte es sein, den Assistenten gleich im **Browser am Laptop** zu öffnen (`http://<IP-DER-ECHO>:2324`) und den Token dort per Copy/Paste einzutragen (so haben wir es nicht gemacht, es ist unsere Empfehlung).

> Ein Long-Lived Token ist wie ein Passwort. Er gehört weder in Chats noch in Screenshots noch in ein Repo. Lösche ihn in Home Assistant, wenn er irgendwo gelandet ist, wo er nicht hingehört.

## Bildschirm automatisch ausschalten

In Kiosk Satellite: *Einstellungen → Bildschirmschoner* (Screensaver) einschalten. Einstellbar sind ein **Idle-Timeout** (Voreinstellung 300 s) und **Bildschirm ausschalten nach**. Damit das Display wirklich ausgeht, braucht die App die Berechtigung **Geräteadministrator**, sonst alternativ „Schwarzen Bildschirm verwenden“. Antippen, Wake Word oder Bewegung vor der Kamera wecken das Gerät. Wir haben 5 Minuten bis zum Bildschirmschoner und weitere 5 Minuten bis zum Display-Aus eingestellt. Doku: <https://kiosksatellite.com/docs/screensavers/>.

Wenn das Gerät nach dem Aufwecken im Bildschirmschoner hängt statt aufs Dashboard zu springen: in den Bildschirmschoner-Einstellungen „Nach dem Aufwecken zum Bildschirmschoner zurückkehren“ auf „Deaktiviert“ stellen.

## Tasten (laut Upstream)

Kurzer Druck auf die Taste schaltet **Privacy** (Mikrofon) um, **3 Sekunden halten** schaltet den Bildschirm. Ein Doppeltipp auf das Display weckt es.

Weiter: [06-home-assistant.md](06-home-assistant.md)
