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

## Praxistest (manuell, auf dem iPhone)

Es gibt keinen automatischen Test im Repository. Nach Änderungen an Ton, Abfolgen oder Layout:

1. Solfeggio 528 tippen: Ton startet ohne Knacksen; Lichtstreifen läuft nach oben, die Krone erscheint kurz; nochmals tippen stoppt.
2. Während des Tons eine andere Frequenz tippen: kurzes Aus- und Einblenden, kein Knacksen.
3. Unter «Mehr» eigene Frequenz «432,5» und «432.5» eingeben: beide gelten als 432,5; «19» und «20001» werden abgelehnt.
4. Gehirn: Alpha binaural mit Kopfhörern (links 200 Hz, rechts 210 Hz) und isochron über Lautsprecher.
5. Yoga «Morgen»: erst Klangschale, nach etwa 6 Sekunden setzen Ton und Atemkurve gemeinsam ein; Überblendung ohne Sprung; am Ende ausblenden und Gong.
6. Profile: «Rucksack ablegen» und «Emotional Release»: Phasenname im Info-Feld wechselt, Seufzer hörbar, Ausblenden am Ende; Atem: «Halten 4 s» einschalten, Kurve zeigt oben ein Plateau, die Anzeige zählt «Anhalten», die Lunge ruht gefüllt; Yoga: «Halten» gilt ab dem nächsten Start; Sekunden-Session «God Frequency» endet nach 15 Sekunden; «Reset Brain» läuft 22 Sekunden mehrstimmig (Einblenden, dann setzt etwa im Sekundentakt Ton für Ton von hoch nach tief ein, gemeinsames Ausklingen ab etwa 13 Sekunden) und pausiert am Ende; mit fester Timer-Zeit (zum Beispiel 2 Minuten) oder «🔁 Schleife» wiederholt sich der 16-Sekunden-Ablauf bis zum Timer-Ende ohne Unterbrechung
7. Timer «Auto» zeigt je Frequenztyp die empfohlene Dauer; fester Timer bleibt bei Frequenzwechsel.
8. Menü: Plus und Minus klappen ein und aus, das «i» klappt automatisch ein; kein Element reicht über den rechten Rand.
9. Symbol oben links an der Figur: Ansicht Figur, Kugel, beides; die Kymatik-Kugel zeigt je Frequenz ein anderes Muster (174 grob, 963 fein), atmet mit der Atemkurve, läuft flüssig und ruckelt nicht.
10. Teilen-Symbol im Footer: QR-Code, Link teilen, «Zum Home-Bildschirm».
11. Seite schliessen und neu öffnen: letzte Frequenz, Lautstärke, Timer, Reiter und Menüzustand sind wiederhergestellt.

## Prüfung im Headless-Browser (Werkzeug ausserhalb des Repositorys)

Verfahren, die bei Änderungen angewendet werden (die Skripte liegen nicht im Repository):

- Layout: für sieben Gerätebreiten (320 bis 1180 Pixel) und alle Reiter die Grenzen aller Elemente gegen die Bildschirm- und die Menübreite messen, auch mit einer breiteren Schrift als Stresstest, und die Höhe auf Überlauf prüfen.
- Ton: Spektrum mit einem Analysator ohne Glättung messen (Frequenz, Überblendung, Klangschale, Seufzer).
- Ablauf: beschleunigte Abfolgen (kurze Phasen), Zustände von Timer, Atemuhr und Phasenanzeige.
- Aktualisierung: lokaler Webserver mit Protokoll (304 bei unveränderter Seite, Neuladen bei neuer Version).
