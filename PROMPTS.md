# Tokenoptimierte Claude-Code-Prompts

## Standardauftrag

```text
Modell: Sonnet.
Arbeite im bestehenden Worktree und Sitzungskontext. CLAUDE.md beachten. Intern gründlich und tokenoptimiert arbeiten; keine laufenden Detailberichte. Nur bei echtem Blocker oder mit knappem Abschlussbericht melden.

Restore-Basis vor Umsetzung nennen und erhalten. Keine destruktiven Git-Aktionen, kein Commit/Push ohne Auftrag.

Auftrag:
[DELTA ZUM BESTEHENDEN AUFTRAG]

Nur betroffene Dateien und Tests bearbeiten. Danach knapp Änderungen, Tests, Risiken, Commit-/Push-Status und Restore-Weg nennen.
```

## Komplexe Ursachenanalyse

```text
Modell: Opus.
Arbeite im bestehenden Kontext und gemäss CLAUDE.md. Analysiere intern tief und ursachenorientiert, aber ohne laufende Statusberichte. Bestehende Restore-Basis erhalten.

Problem:
[PROBLEM]

Keine Symptome kaschieren, Tests nicht abschwächen, keine pauschalen Delays. Nur betroffene Tests wiederholen. Melde nur echte Blocker oder den knappen Abschlussbericht mit Ursache, Lösung, Tests, Risiken und Restore-Weg.
```

## Commit und Push nach Abnahme

```text
Modell: Sonnet.
Prüfe final Diff, Tests, Dokumentation, Arbeitsstatus und Restore-Basis. Committe ausschliesslich die freigegebenen Dateien auf dem aktuellen Feature-Branch und pushe normal, ohne Force-Push. main nicht verändern.

Danach knapp: Commit-Hash, Branch, Dateien, Teststatus, sauberer Worktree und konkreter Restore-Weg.
```
