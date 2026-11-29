# Changelog

## Unveröffentlicht

### Hinzugefügt

- 2026-11-29: Web-App: feinere Figur (Linien-Silhouette mit Aura); Menü «Alle / Einschlafen / Ausgleich / Fokus» mit den neun Solfeggio-Frequenzen (174, 285, 396, 417, 528, 639, 741, 852, 963; 432 entfällt als Preset, bleibt über «Eigene Frequenz» wählbar; neuer Standardwert 174); Naturklänge Vögel, Wald, Wiese als zuschaltbare, live erzeugte Nachbildungen (Web Audio, keine Aufnahmen) mit eigener Lautstärke. Signalweg umgebaut: Oszillator, Frequenzwechsel, Ton-Lautstärke und Naturklänge laufen über eine gemeinsame Master-Stufe für Start, Pause und Fade-out. Betrifft nur `docs/index.html`. Tests: Headless-Browser (Menü, Frequenzmessung 528 Hz, Naturklänge ohne Fehler, Pause), Sichtprüfung; Hörtest der Naturklänge und der Master-Fades auf dem iPhone offen.

- 2026-11-29: Web-App neu gestaltet: animierte Schwungwelle (Wellenzahl folgt der Frequenz, Höhe der Lautstärke, Ausblenden im Fade-out), die vier wichtigsten Frequenzen (174, 396, 432, 528) nebeneinander, Timer in einer Zeile, Figur kleiner mit Erklärung daneben, Glas-Optik. Tonlogik unverändert. Betrifft nur `docs/index.html`. Tests: Headless-Browser (Tippen auf Favorit und Körperpunkt, Kategorie, eigene Frequenz, Timer, keine Skriptfehler), Sichtprüfung; Hörtest auf dem iPhone offen.

- 2026-11-29: Web-App: Frequenzen an einer eigenen, gezeichneten sitzenden Figur (Chakra-Stellen), Kategorien «Einschlafen & Entspannen», «Ausgleich & Wohlbefinden», «Fokus & Meditation» und Karten mit Anwendungsvorschlag je Frequenz; die Preset-Kacheln entfallen. Zuordnungen sind traditionell, nicht wissenschaftlich belegt (Hinweis in der App). Betrifft nur `docs/index.html`, die Xcode-App ist unverändert. Tests: Headless-Browser (Tippen auf Körperpunkt startet Ton, Kategoriefilter, keine Skriptfehler), Sichtprüfung; Hörtest offen.

- 2026-11-29: Web-App `docs/index.html` (eine Datei, Web Audio) als Alternative zur Xcode-App. Risiko: gering (neue Datei). Tests: im Headless-Browser Preset, eigene Frequenz, Fehlereingabe, Timer, Pause ohne Fehler; Hörtest und Sperrbildschirm auf dem iPhone offen.

- 2026-11-29: Erste Fassung der iPhone-App «Solfeggio» (SwiftUI, iOS 17+): Sinuston per `AVAudioSourceNode`, 10 Presets, eigene Frequenz, Lautstärke, Timer mit 30 s Fade-out, knackserfreier Frequenzwechsel, Hintergrundwiedergabe, Sperrbildschirm-Steuerung, Wiederanlauf nach Unterbrechungen, lokale Speicherung. Umfang: neue Dateien in `Solfeggio/`, `Solfeggio.xcodeproj`, Dokumentation. Risiko: gering für Bestand (nur neue Dateien); Projektdatei und Code wurden auf Linux ohne Xcode erstellt und nicht kompiliert. Tests: nur statische Prüfung, Praxistest auf dem iPhone steht aus.

### Geändert

### Behoben

### Bekannte Einschränkungen

- Noch nicht in Xcode gebaut und nicht auf einem Gerät getestet.
- `main` enthält vor dem Merge keinen geprüften App-Stand.
