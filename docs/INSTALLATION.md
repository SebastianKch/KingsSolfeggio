# Installation auf dem iPhone (ohne App Store, kostenlos)

Voraussetzungen: Mac mit Xcode 15 oder neuer (kostenlos im Mac App Store), iPhone mit iOS 17 oder neuer, Lightning-/USB-C-Kabel, eigene Apple-ID (kostenlos, kein Entwicklerprogramm nötig).

## 1. Projekt öffnen

```bash
gh repo clone SebastianKch/KingsSolfeggio
cd KingsSolfeggio
git switch feature/solfeggio-app
open Solfeggio.xcodeproj
```

## 2. Apple-ID in Xcode eintragen

1. Xcode → *Settings* → *Accounts* → «+» → *Apple ID* und anmelden.

## 3. Signierung einstellen

1. Links das Projekt «Solfeggio» wählen, dann das Target «Solfeggio» → Tab *Signing & Capabilities*.
2. *Automatically manage signing* aktiviert lassen, bei *Team* die eigene Apple-ID («Personal Team») wählen.
3. *Bundle Identifier* eindeutig machen, z. B. `com.deinname.Solfeggio` (die Vorgabe `com.example.Solfeggio` ist meist schon vergeben).
4. Der Eintrag «Background Modes → Audio» ist über `Info.plist` (`UIBackgroundModes = audio`) bereits gesetzt; es ist keine Capability nötig.

## 4. iPhone vorbereiten

1. iPhone per Kabel anschliessen und entsperren, «Diesem Computer vertrauen» bestätigen.
2. iPhone: *Einstellungen → Datenschutz & Sicherheit → Entwicklermodus* einschalten, iPhone startet neu, Aktivierung bestätigen.

## 5. Bauen und starten

1. Oben in Xcode das angeschlossene iPhone als Ziel wählen.
2. Run (⌘R).
3. Beim ersten Start meldet iOS «Nicht vertrauenswürdiger Entwickler»: *Einstellungen → Allgemein → VPN & Geräteverwaltung* → eigene Apple-ID wählen → *Vertrauen*. Danach die App erneut starten.

Hinweis: Mit einer kostenlosen Apple-ID läuft die App 7 Tage. Danach in Xcode erneut mit ⌘R installieren (Daten bleiben erhalten, solange die App nicht gelöscht wird).

## Schnelltest

1. Preset **432** tippen: Der Ton startet, die Anzeige zeigt «432 Hz».
2. Lautstärke mit dem Regler einstellen.
3. Anderes Preset tippen: Der Ton blendet kurz aus und mit der neuen Frequenz wieder ein.
4. Timer **15 Min** wählen, Bildschirm sperren: Ton läuft weiter, Pause/Play am Sperrbildschirm bedienbar.
5. App neu starten: Letzte Frequenz, Lautstärke und Timer sind wieder eingestellt.

Ausführliche Prüfliste: `docs/TESTING.md`.

## Fehlersuche

- *Failed to register bundle identifier*: Bundle Identifier ändern (Schritt 3).
- *Developer Mode disabled*: Schritt 4 durchführen.
- Kein Ton: Stummschalter spielt bei dieser App keine Rolle (Kategorie «playback»); Lautstärke am iPhone und in der App prüfen.
