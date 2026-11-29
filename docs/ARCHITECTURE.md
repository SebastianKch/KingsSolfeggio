# Architektur

## Projektüberblick

Einfache SwiftUI-App (iOS 17+, Swift 5.9+) ohne externe Bibliotheken. Der Ton wird in Echtzeit mit `AVAudioEngine` und `AVAudioSourceNode` erzeugt (kein Sample, keine Audiodatei). Keine Netzwerk-, Mikrofon-, Aufnahme- oder Standortfunktionen.

## Hauptkomponenten

- `Solfeggio/SolfeggioApp.swift`: Einstiegspunkt, erzeugt das `PlayerModel`.
- `Solfeggio/ContentView.swift`: gesamte Oberfläche (dunkel, deutsch): grosse Frequenzanzeige, Play/Pause, Lautstärke, Timer, Presets, eigene Frequenz, Info-Text.
- `Solfeggio/PlayerModel.swift`: `@Observable`-Zustand und Steuerung: Wiedergabe, Frequenzwechsel, Lautstärke, Timer mit Fade-out, `MPRemoteCommandCenter` (Play/Pause am Sperrbildschirm), Now-Playing-Anzeige, Unterbrechungen, Routenwechsel, Speicherung.
- `Solfeggio/ToneEngine.swift`: Tonerzeugung. Render-Callback mit `Double`-Phasenakkumulator (`Phase += Frequenz / Samplerate`) und sampleweiser linearer Lautstärkerampe.
- `Solfeggio/Frequency.swift`: Presets, Wertebereich 20–20 000 Hz, Eingabe lesen (Komma/Punkt), Anzeige.
- `Solfeggio/Info.plist`: `UIBackgroundModes = audio`, dunkles Erscheinungsbild.

## Abläufe

- **Start/Pause:** Lautstärke wird per Rampe ein- bzw. ausgeblendet (1,0 s bzw. 0,4 s); danach wird die Engine pausiert.
- **Frequenzwechsel während der Wiedergabe:** 0,12 s ausblenden, nach 0,16 s Frequenz tauschen, 0,2 s einblenden; dadurch keine Knackser.
- **Timer:** Zeitpunkt des Endes wird beim Start berechnet; Prüfung alle 0,5 s. Ab 30 Sekunden Restzeit fährt die Lautstärke linear auf 0, danach Pause. Ein Wechsel des Timers während der Wiedergabe startet ihn neu.
- **Unterbrechungen:** Anruf, Wecker u. Ä. setzen die App auf «Pausiert»; mit dem Hinweis `shouldResume` startet die Wiedergabe automatisch neu. Trennen von Kopfhörern/Bluetooth pausiert. Änderungen der Audio-Konfiguration (Samplerate) bauen den Audiograph neu auf.
- **Lautstärkekennlinie:** Zielpegel = Regler² × 0,9 (feinere Abstufung bei leiser Wiedergabe, Reserve gegen Übersteuern).

## Datenmodell und Persistenz

`UserDefaults` (lokal, nur auf dem Gerät): `lastFrequency` (Double), `volume` (Double 0–1), `timerMinutes` (Int, 0 = Endlos). Keine weiteren Daten.

## Geschützte Bereiche

Bereiche, die nur mit gezielten Regressionstests geändert werden dürfen:

- `ToneEngine.swift` (Render-Callback läuft auf dem Audio-Thread: keine Speicherallokation, keine Sperren, keine Objective-C/Swift-Aufrufe mit Laufzeitkosten).
- `Info.plist` (`UIBackgroundModes`).

## Architekturentscheidungen

Siehe `docs/DECISIONS.md`.
