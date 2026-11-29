# KingsSolfeggio

Web-App für das iPhone (und jeden Browser): exakte Frequenzen als reiner Sinuston zum Entspannen, Einschlafen und für kurze Pausen. Eine einzelne Seite (`docs/index.html`), keine Installation aus dem App Store, kein Abo, keine Werbung, keine Konten, keine Bibliotheken.

## Bereiche

| Reiter | Inhalt |
|---|---|
| Profile | Sitzungen mit Ton, Dauer und Atemrhythmus in einem Tipp (Overthinker, Nervenreset, Calm down, Einschlafen, Fokus, Meditation), zwei Reisen mit Phasen («Rucksack ablegen», «Emotional Release») und sechs Sekunden-Sessions (unter anderem God Frequency, 15 s) |
| Solfeggio | die neun Frequenzen (174, 285, 396, 417, 528, 639, 741, 852, 963 Hz) mit Bedeutung und empfohlener Dauer |
| Gehirn | Delta, Theta, Alpha, Beta, Gamma als binaurale oder isochrone Töne über einem 200-Hz-Träger |
| Engel | Engelszahlen 111 bis 1111 Hz mit symbolischer Bedeutung |
| Atem | ruhige Frequenzen mit Atemkurve (4 s ein, 6 s aus) |
| Yoga | fünf Abfolgen mit Überblendung, Klangschale zur Einleitung und Gong am Ende |
| Mehr | eigene Frequenz (20 bis 20 000 Hz), Naturklänge (Vögel, Wald, Wiese, nachgebildet), Hinweise |

Dazu: Timer mit «Auto» (empfohlene Dauer je Frequenztyp) und Fade-out, Atemkurve mit Sternen an den Umkehrpunkten, feine Linienfigur mit Leuchten und Krone, Menü zum Ein- und Ausklappen, Teilen mit QR-Code, «Zum Home-Bildschirm», automatische Aktualisierung.

Alle Töne entstehen live auf dem Gerät (Web Audio, Sinus, keine Audiodateien). Die Frequenzen sind kein medizinisches Heilmittel, sondern ein Entspannungsinstrument.

## Nutzen

- **Veröffentlichen:** GitHub Pages (*Settings → Pages → Branch wählen, Ordner `/docs`*). Anleitung und Alternativen: `docs/INSTALLATION.md`.
- **Auf dem iPhone:** Link in Safari öffnen, *Teilen → Zum Home-Bildschirm*. Bei gesperrtem Bildschirm kann Safari den Ton beenden; das ist nicht garantiert.
- **Verteilen:** QR-Code in `docs/qr/` (Figur in der Mitte, Inhalt ist der Seitenlink).
- **Datenschutz:** Alles läuft auf dem Gerät; gespeichert werden nur Einstellungen im Browser. Einzige Netzwerkanfrage: Die App fragt beim Öffnen und nach längerer Pause bei derselben Seite nach, ob es eine neue Version gibt (meist antwortet der Server nur «unverändert»), und lädt sich dann neu, nie mitten in einer Sitzung.

## Aufbau

| Pfad | Inhalt |
|---|---|
| `docs/index.html` | die gesamte App (Seite, Gestaltung, Programm) |
| `docs/manifest.webmanifest`, `docs/icons/` | Name, Vollbildmodus und Symbole für den Home-Bildschirm |
| `docs/qr/` | QR-Code mit Figur |
| `docs/INSTALLATION.md` | Veröffentlichen und aufs iPhone bringen |
| `docs/ARCHITECTURE.md` | Architektur |
| `docs/` | übrige Projektdokumente (Changelog, Entscheidungen, Tests, Restore, aktive Version) |

Eine frühere native iPhone-App (SwiftUI, Xcode) wurde entfernt; sie bleibt in der Git-Historie (siehe `docs/DECISIONS.md`).

Arbeitsregeln für Claude Code: `CLAUDE.md`. Wiederherstellung: `docs/RESTORE.md`.
