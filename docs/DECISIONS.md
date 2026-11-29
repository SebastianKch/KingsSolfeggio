# Architektur- und Arbeitsentscheidungen

## Vorlage

### YYYY-MM-DD · Titel

- Entscheidung:
- Grund:
- Auswirkungen:
- Betroffene Dateien:
- Tests:
- Restore-Basis:

### 2026-11-29 · Xcode-Projekt ohne Zusatzwerkzeug, Presets starten die Wiedergabe

- Entscheidung: Das Xcode-Projekt (`project.pbxproj`) liegt direkt im Repository (kein XcodeGen o. Ä.). Ein Tipp auf ein Preset oder «Abspielen» bei der eigenen Frequenz wählt die Frequenz und startet die Wiedergabe.
- Grund: Keine zusätzlichen Werkzeuge nötig; wenige Bedienschritte im Bett.
- Auswirkungen: Die Projektdatei wurde ohne Xcode erzeugt und ist noch nicht auf einem Mac geöffnet worden (siehe `docs/ACTIVE_VERSION.md`). Bundle-ID `com.example.Solfeggio` muss für die eigene Signierung geändert werden.
- Betroffene Dateien: `Solfeggio.xcodeproj/project.pbxproj`, `Solfeggio/ContentView.swift`
- Tests: siehe `docs/TESTING.md`
- Restore-Basis: `main` (Commit «Initial commit»)
