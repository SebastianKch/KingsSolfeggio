# Architektur- und Arbeitsentscheidungen

## Vorlage

### YYYY-MM-DD · Titel

- Entscheidung:
- Grund:
- Auswirkungen:
- Betroffene Dateien:
- Tests:
- Restore-Basis:

### 2026-11-29 · Xcode-Projekt ohne Zusatzwerkzeug, Presets starten die Wiedergabe (abgelöst, siehe nächsten Eintrag)

- Entscheidung: Das Xcode-Projekt (`project.pbxproj`) liegt direkt im Repository (kein XcodeGen o. Ä.). Ein Tipp auf ein Preset oder «Abspielen» bei der eigenen Frequenz wählt die Frequenz und startet die Wiedergabe.
- Grund: Keine zusätzlichen Werkzeuge nötig; wenige Bedienschritte im Bett.
- Auswirkungen: Die Projektdatei wurde ohne Xcode erzeugt und ist noch nicht auf einem Mac geöffnet worden (siehe `docs/ACTIVE_VERSION.md`). Bundle-ID `com.example.Solfeggio` muss für die eigene Signierung geändert werden.
- Betroffene Dateien: `Solfeggio.xcodeproj/project.pbxproj`, `Solfeggio/ContentView.swift`
- Tests: siehe `docs/TESTING.md`
- Restore-Basis: `main` (Commit «Initial commit»)

### 2026-11-29 · Xcode-App entfernt, die Web-App ist das Produkt

- Entscheidung: Die ursprüngliche native iPhone-App (SwiftUI, `Solfeggio/` und `Solfeggio.xcodeproj`) wird aus dem Repository entfernt. Das Produkt ist die Web-App `docs/index.html`.
- Grund: Die Web-App läuft ohne Mac, Xcode und Apple-ID, wurde laufend weiterentwickelt und hat deutlich mehr Funktionen; die Xcode-App wurde nie gebaut oder auf einem Gerät getestet.
- Auswirkungen: Keine Pflege der nativen App mehr; Dokumente auf die Web-App umgestellt (README, CLAUDE.md, Architektur, Installation, Tests, aktive Version). Native Funktionen wie Sperrbildschirm-Steuerung über das Betriebssystem fehlen der Web-App nur teilweise (Media Session), Hintergrundton auf iOS ist nicht garantiert.
- Betroffene Dateien: gelöscht `Solfeggio/`, `Solfeggio.xcodeproj/`; angepasst `README.md`, `CLAUDE.md`, `.gitignore`, `docs/ACTIVE_VERSION.md`, `docs/ARCHITECTURE.md`, `docs/INSTALLATION.md`, `docs/TESTING.md`, `docs/CHANGELOG.md`
- Tests: Web-App unverändert (Version 1.10.1); Verweise geprüft
- Restore-Basis: Commit vor der Bereinigung (letzter Commit mit der Xcode-App); Wiederherstellung einer einzelnen Datei mit `git restore --source=<Commit> -- Solfeggio/` (siehe `docs/RESTORE.md`)
