# Solfeggio

Native iPhone-App (SwiftUI, iOS 17+), die exakte Frequenzen als reinen Sinuston abspielt, zum Entspannen und Einschlafen.

- Presets: 174, 285, 396, 417, 432, 528, 639, 741, 852, 963 Hz
- Eigene Frequenz von 20 bis 20 000 Hz (Komma oder Punkt)
- Lautstärke, Timer (15/30/45/60/90 Minuten oder Endlos) mit 30 Sekunden Fade-out
- Läuft bei gesperrtem Bildschirm weiter, Steuerung über den Sperrbildschirm
- Kein Abo, keine Werbung, keine externen Dienste, keine Netzwerkanfragen, keine Datenerfassung, nur Apple-Frameworks

Frequenzen sind kein medizinisches Heilmittel, sondern ein Entspannungsinstrument.

## Web-App (ohne Xcode, direkt im iPhone-Safari)

`docs/index.html` ist eine einzelne Seite mit gleichem Umfang (Presets, eigene Frequenz, Lautstärke, Timer mit Fade-out, Sinus per Web Audio). Sie wird über GitHub Pages ausgeliefert (Einstellung: *Settings → Pages → Branch wählen, Ordner `/docs`*). Die Web-App prüft beim Öffnen und nach längerer Pause auf derselben Seite, ob es eine neue Version gibt, und lädt sich dann selbst neu (nie mitten in einer Sitzung; es werden keine Daten gesendet). Auf dem iPhone den Link in Safari öffnen, *Teilen → Zum Home-Bildschirm*. Bei gesperrtem Bildschirm kann Safari den Ton beenden; das ist nicht garantiert.

QR-Code zum Verteilen der Web-App: `docs/qr/` (Logo in der Mitte, Inhalt ist der Seitenlink).

## Aufbau

| Pfad | Inhalt |
|---|---|
| `Solfeggio.xcodeproj` | Xcode-Projekt |
| `Solfeggio/` | Quellcode, `Info.plist`, Assets |
| `docs/INSTALLATION.md` | Anleitung: kostenlos mit eigener Apple-ID aufs iPhone installieren, Testen |
| `docs/ARCHITECTURE.md` | Architektur |
| `docs/` | übrige Projektdokumente (Changelog, Restore, Tests, Entscheidungen) |

## Schnellstart

1. `Solfeggio.xcodeproj` in Xcode öffnen.
2. Unter *Signing & Capabilities* das eigene Team wählen und die Bundle-ID eindeutig machen.
3. iPhone anschliessen, als Ziel wählen, Run (⌘R).

Details: `docs/INSTALLATION.md`.

Arbeitsregeln für Claude Code: `CLAUDE.md`. Wiederherstellung: `docs/RESTORE.md`.
