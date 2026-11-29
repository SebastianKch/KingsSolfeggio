# Projektregeln für Claude Code

Diese Datei gilt für dieses Repository. Globale persönliche Regeln in `~/.claude/CLAUDE.md` gelten zusätzlich.

## Arbeitsweise

- Arbeite im bestehenden Sitzungskontext und beachte diese Datei.
- Arbeite intern gründlich, ursachenorientiert und tokenoptimiert.
- Gib keine laufenden Detailberichte aus. Melde dich nur bei einem echten Blocker oder mit einem knappen Abschlussbericht.
- Behandle Folgeaufträge als Delta; wiederhole keine bekannten Anforderungen, Analysen oder Testergebnisse.
- Ändere nur betroffene Dateien und führe nur notwendige Tests aus. Technische Tiefe, Qualität und Sicherheit dürfen nicht reduziert werden.
- Setze keine unbeauftragten Funktionen, Bereinigungen oder Architekturumbauten um.
- Entferne oder überschreibe bestehendes Verhalten und Standardwerte nie stillschweigend. Erweiterungen kommen zusätzlich; was vorher galt (zum Beispiel die eigene Dauer einer Sitzung), bleibt der Standard. Eine bewusste Änderung am Bestehenden nur auf ausdrücklichen Auftrag und im Changelog benannt.
- Der Arbeitsumfang bleibt proportional zu Risiko und Tragweite. Setze kleine, eindeutige, risikoarme Änderungen direkt um, frage bereits beantwortete Entscheidungen nicht erneut ab, aktualisiere Architektur-, Hilfe-, Handbuch- und Changelog-Dokumentation nur, wenn sie sachlich betroffen ist, und teste gezielt statt pauschal. Sicherheits-, Qualitäts- und Restore-Regeln bleiben davon unberührt.

## Wiederherstellbarkeit

Vor jeder Änderung:

1. Nenne Repository, Branch/Worktree, `HEAD`, Arbeitsstatus und die geprüfte Restore-Basis.
2. Falls keine sichere Restore-Basis existiert, richte sie vor fachlichen Änderungen ein.
3. Erhalte den letzten funktionierenden Stand vollständig.
4. Neue Arbeit erfolgt auf einem separaten Branch oder Worktree.

Verboten ohne ausdrücklichen Einzelauftrag:

- `git reset --hard`
- `git clean`
- Force-Push
- History-Rewrite
- direktes Überschreiben von `main`
- Löschen funktionierender Branches, Tags oder Versionen
- Verwerfen fremder uncommittierter Änderungen

Claude-Checkpoints sind nur Zusatzschutz. Git/GitHub ist die dauerhafte Restore-Basis.

## Umsetzung und Tests

- Vor Änderungen relevante Baseline prüfen.
- Ursache beheben; Tests nicht abschwächen oder durch pauschale Wartezeiten künstlich grün machen.
- Vor Commit/Push prüfen: Syntax, betroffene Funktionen, relevante Regressionen, Diff zur Restore-Basis, Dokumentation und Arbeitsstatus.
- Temporäre Logs, Screenshots, Downloads und Testartefakte nicht ungefragt committen.

## Commit und Push

- Nicht committen oder pushen, sofern dies nicht ausdrücklich beauftragt wurde.
- Kein direkter Push auf `main`, sofern nicht ausdrücklich beauftragt.
- Kein Force-Push.
- Commits klein, eindeutig und gezielt rücksetzbar halten.

## Abschlussbericht

Knapper Bericht mit:

1. Änderungen
2. Tests
3. geänderten Dateien
4. verbleibenden Risiken
5. Commit-/Push-Status
6. Restore-Basis und konkretem Wiederherstellungsweg

## Modellwahl

- Standard: **Sonnet** für klar definierte Implementierungen, Korrekturen, Dokumentation und gezielte Tests.
- **Opus** nur für komplexe Ursachenanalysen, schwierige Architekturentscheidungen, sicherheitskritische Änderungen oder wenn Sonnet nachweislich nicht zuverlässig weiterkommt.
- Modellwechsel knapp begründen.

## Projektspezifischer Kontext

- Zweck: Web-App «KingsSolfeggio»: spielt exakte Frequenzen als reinen Sinuston zum Entspannen und Einschlafen (Profile, Solfeggio, Gehirn, Engel, Atem, Yoga); keine Konten, keine Werbung, keine Datenerfassung
- Produktive Hauptdatei/Startpunkt: `docs/index.html` (einzelne Datei, alles inline; dazu `docs/manifest.webmanifest`, `docs/icons/`, `docs/qr/`)
- Build: kein Build; die Datei wird über GitHub Pages (Ordner `/docs`) ausgeliefert
- Tests: kein automatischer Test im Repository; manueller Praxistest nach `docs/TESTING.md`, dazu Prüfung im Headless-Browser (Breite und Höhe auf mehreren Gerätebreiten, Spektrum der Töne)
- Geschützte Bereiche: Tonerzeugung und Signalweg in `docs/index.html` (Abschnitte «Ton», «Yoga-Abfolgen», «Klangschale») nur mit Hör- und Spektrumprüfung ändern; keine Netzwerkanfragen ausser der Versionsprüfung auf derselben Seite, keine Mikrofon- oder Standortfunktionen, keine Drittanbieter-Skripte
- Versionsschema: `APP_VERSION` (Major.Minor.Patch) und `APP_DATE` (JJJJMMTT) in `docs/index.html`, angezeigt als `v1.18.0.20261129`; einzige Quelle; bei jeder inhaltlichen Änderung erhöhen und in `docs/CHANGELOG.md` eintragen
