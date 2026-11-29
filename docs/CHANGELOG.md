# Changelog

## Unveröffentlicht

### Hinzugefügt

- 2026-11-29: Web-App: Figur als feine Linienzeichnung (Stil Modeillustration, ohne Füllung) statt weicher Silhouette; Profile ohne Naturklänge und ohne Klangschale, nur Gehirnwellen-Band, Atemrhythmus und Dauer, Karten zeigen nur die Dauer; neues Profil «God Frequency» (963 Hz, 15 Sekunden, Pineal Gland Activation); Timer um 15 Sekunden erweitert (Fade-out passt sich der Dauer an, höchstens 20 Prozent); Footer nur noch «Copyright by S.K.», der Hinweistext steht einmal im Tab «Mehr». QR-Code mit der Figur in der Mitte (`docs/qr/solfeggio-qr-450.png` und `docs/qr/solfeggio-qr-1800.png`), Inhalt ist der Seitenlink. Tests: Headless-Browser auf vier Bildschirmgrössen ohne Überlauf und Skriptfehler, God-Profil endet nach 15 Sekunden, QR-Code mit zwei Dekodern geprüft (zxing: lesbar auch verkleinert auf 120 Pixel, unscharf und gedreht; OpenCV liest bereits das Original nicht); Scan mit dem iPhone-Kamera offen.

- 2026-11-29: Web-App: neuer Tab «Profile» (Standard beim ersten Start) mit sechs Anwendungsprofilen (Overthinker, Nervenreset, Calm down, Einschlafen, Fokus, Meditation); ein Tipp setzt Ton, Naturklang, Timer und Atemrhythmus und startet, nochmals tippen stoppt. Aufklappbare Erklärung «Erklärung lesen» unter den Reitern (ersetzt die Figur, scrollt intern) mit Empfehlungshilfe «Was passt zu mir?» und Beschreibung je Bereich. Timer als Auswahl ab 5 Minuten (5, 10, 15, 20, 30, 45, 60, 90, endlos). Hinweise zu fehlender wissenschaftlicher Belegung nur noch einmal im Footer statt bei jeder Frequenz. Figur weicher und organischer statt technischer Linienzeichnung. Betrifft nur `docs/index.html`. Tests: Headless-Browser (alle Tabs mit und ohne Erklärung auf iPhone 15, SE, iPad hoch und quer ohne Scrollen und Skriptfehler; Profilwerte Overthinker isochron 10 Hz, Einschlafen binaural 200 und 202 Hz, Meditation 200 und 206 Hz; Timer 5 Minuten), Sichtprüfung; Hörtest offen.

- 2026-11-29: Web-App als Ansicht ohne Scrollen mit Tabs Solfeggio, Gehirn, Engel, Atem, Yoga, Mehr (Phone, Tablet hoch und quer). Neu: Gehirnwellen-Labor (Delta 2, Theta 6, Alpha 10, Beta 14, Gamma 40 Hz) als binaurale Töne (links 200 Hz, rechts 200 Hz + Bandfrequenz, Kopfhörer) oder isochrone Pulse (200-Hz-Träger, Amplitude mit exakt der Bandfrequenz moduliert), da Töne unter 20 Hz nicht hörbar sind; Engelszahlen 111 bis 999 Hz als symbolische Frequenzen; Atemarbeit (174, 285, 396, 432 Hz) mit optionalem Atemrhythmus 4 s ein, 6 s aus (Aura-Animation); Yoga (396, 417, 528, 639, 741, 852 Hz) mit Klangschale beim Start (Sinus-Teiltöne, abklingend), Schalter und Button «Anschlagen». Figur schlanker und je Bereich eingefärbt (Gehirn blau, Engel gelb weich, Atem türkis, Yoga violett). Erneutes Tippen auf die laufende Frequenz stoppt den Ton. Footer mit «Copyright © S.K.» und neutralen Hinweisen. Betrifft nur `docs/index.html`. Tests: Headless-Browser auf iPhone-15-, iPad- (hoch und quer) und SE-Grösse ohne Scrollen, Zustandswerte der Oszillatoren (binaural 200 und 210 Hz, isochron mit 10 Hz Modulation), alle Tabs ohne Skriptfehler; Hörtest auf dem iPhone offen.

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
