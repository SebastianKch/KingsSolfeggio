# Architektur

## Projektüberblick

Eine einzelne Seite (`docs/index.html`) mit eingebettetem Stil und Programm, ohne Bibliotheken und ohne Bauprozess. Töne entstehen live mit Web Audio (Sinus, kein Sample, keine Audiodatei). Ausgeliefert über GitHub Pages (Ordner `/docs`).

## Dateien

- `docs/index.html`: die gesamte App
- `docs/manifest.webmanifest`, `docs/icons/icon-180|192|512.png`: Name, Vollbildmodus, Symbole für den Home-Bildschirm
- `docs/qr/`: QR-Code mit Figur (zwei Grössen); das Bild für das Teilen-Fenster ist zusätzlich in `index.html` eingebettet

## Aufbau von `index.html` (Abschnitte im Programm)

- **Daten:** Solfeggio-Frequenzen mit Bedeutung, Gehirn-Bänder, Engelszahlen, Profile, Reisen mit Phasen (`PSEQ`), Sekunden-Sessions, Yoga-Abfolgen, Erklärungstexte (`READ`), Themenfarben je Reiter
- **Zustand und Speicherung:** Variablen der aktuellen Sitzung; gespeichert werden Einstellungen im Browser (`localStorage`: `view`, `freq`, `kind`, `brainHz`, `brainMode`, `tab`, `vol`, `natvol`, `timer`, `tauto`, `nat`, `breath`, `bowl`, `ybreath`, `pfv`, `sigh`, `dock`)
- **Ton:** Signalweg Oszillatoren → Pan/Isochron-Modulation → Frequenzwechsel (`swapG`) → Ton-Lautstärke (`toneG`) → Hauptstufe (`master`: Start, Pause, Fade-out); Naturklänge über `natG` in die Hauptstufe. Modi: rein (ein Sinus), binaural (links 200 Hz, rechts 200 Hz plus Band, Kopfhörer), isochron (200-Hz-Träger, Amplitude mit der Bandfrequenz moduliert)
- **Abfolgen:** zwei Sinus-Stimmen mit Kreuzblende (12 s, gleichbleibende Gesamtlautstärke), geplant auf der Audio-Uhr; gilt für Yoga und die Reisen; Seufzer als gefiltertes Rauschen
- **Klangteppich:** Sekunden-Session «Reset Brain» (`PAD`, `startPad`/`padFill`/`stopPad`): 16 Sinus-Oszillatoren mit stückweise linearen Verlaufskurven direkt an `toneG`, `swapG` stumm. Aufbau: Einblenden (2,5 s) und ein Ablauf von 16 s, der sich wiederholt (sechs Minuten Vorlauf auf der Audio-Uhr, Nachplanung alle 15 s). Dauer: nach dem Timer, wenn eine feste Zeit gewählt oder «🔁 Schleife» (`padLong`) an ist, sonst 22 s. Die Kugel folgt dem Teppich über `padFocus` (Schwerpunkt der Kette, zuletzt eingesetzter Ton) in `cymaParams`. Frequenzen und Verläufe stammen aus der Analyse der Referenzaufnahme des Auftraggebers (22 s, Spektrum bis 8 kHz).
- **Klangschale:** feste, tiefe Tibet-Schale aus Sinus-Teiltönen (Einleitung 6 s vor den Tönen, Gong am Ende über einen eigenen Ausgang, der das Ausblenden umgeht)
- **Naturklänge:** Vögel, Wald, Wiese aus Rauschen und Tönen
- **Oberfläche:** Reiter, Karten (Bedeutung vor Frequenz), Info-Feld, Erklärung («i»), Menü zum Einklappen, Timer mit «Auto»
- **Figur und Animation:** feine Linienfigur (SVG), Schwungwelle (Canvas), Leuchten, Lichtstreifen mit Krone, Atemkreis, Atemkurve mit Schweif und Sternen
- **Kugel:** Kymatik-Kugel im Canvas hinter oder statt der Figur (`drawOrb`, `cymaParams`): Überlagerung ebener Wellen (Zähligkeit nach Quersumme der Frequenz, Feinheit nach Frequenz), auf eine Kugel projiziert und schattiert, Atem- oder Eigenpuls, Taktwellen der Gehirn-Modi, Pegel aus einem Analysator an `master` und `bowlBus`; Ansicht Figur, Kugel oder beides, gespeichert unter `view`
- **Teilen und Kopieren:** Fenster mit QR-Code, Web Share, «Zum Home-Bildschirm»
- **Aktualisierung:** bedingte Anfrage an die eigene Seite beim Öffnen und nach längerer Pause; Vergleich von `APP_VERSION` und `APP_DATE`; Neuladen nie während eines Tons; Schleifenschutz

## Datenmodell und Persistenz

Nur `localStorage` im Browser (siehe oben). Keine Server, keine Konten.

## Geschützte Bereiche

Nur mit gezielter Prüfung ändern (Hören und Spektrum, Layout auf mehreren Gerätebreiten):

- Ton und Signalweg (Abschnitte «Ton», «Yoga-Abfolgen», «Klangschale», «Naturklänge»)
- Layout-Raster der Seite (`main` mit `minmax(0, 1fr)` und schrumpfbaren Zeilen; ein zu breites Element lässt die Seite über den Rand laufen)
- Versionsprüfung (keine weiteren Netzwerkanfragen)

## Architekturentscheidungen

Siehe `docs/DECISIONS.md`.
