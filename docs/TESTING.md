# Teststrategie

## Baseline

Vor Änderungen relevante bestehende Tests und Ausgangsverhalten dokumentieren.

## Gezielte Tests

Nur direkt betroffene Funktionen und realistische Negativfälle prüfen.

## Regression

Vollständige Suite ausführen, wenn zentrale Daten-, Persistenz-, Export-, Sicherheits- oder Architekturpfade betroffen sind.

## Abschluss

- Syntax/Build
- Funktionstests
- relevante Regressionen
- keine unbeabsichtigten Änderungen
- Diff zur Restore-Basis
- Dokumentationskonsistenz
- Restore-Weg geprüft

## Praxistest Solfeggio (manuell, auf dem iPhone)

Es gibt keinen automatischen Test. Nach jeder Änderung an `ToneEngine.swift`, `PlayerModel.swift` oder `Info.plist`:

1. Preset 432 tippen: Ton startet ohne Knacksen; Anzeige «432 Hz».
2. Während des Tons ein anderes Preset tippen: kurzes Aus- und Einblenden, kein Knacksen.
3. Eigene Frequenz «432,5» und «432.5» eingeben: beide werden als 432,5 übernommen; «19» und «20001» werden abgelehnt.
4. Bildschirm sperren: Ton läuft weiter; Pause und Play am Sperrbildschirm funktionieren.
5. Timer 15 Min wählen: Restzeit zählt herunter; in den letzten 30 Sekunden blendet der Ton aus, danach Pause.
6. Anruf/Wecker simulieren (Siri starten): Wiedergabe pausiert und startet danach wieder.
7. App beenden und neu öffnen: letzte Frequenz, Lautstärke und Timer sind wiederhergestellt.

Optional Frequenzgenauigkeit prüfen: Tonausgabe mit einem Spektrum-/Tuner-App (z. B. auf einem zweiten Gerät) messen.
