# GitHub Claude Safe Template

Standardvorlage für neue GitHub-Projekte mit Claude Code.

## Ziele

- jederzeitiger Restore auf den letzten geprüften Stand
- Änderungen nur nachvollziehbar und versioniert
- tokenoptimierte Claude-Code-Arbeit ohne Qualitätsverlust
- klare Trennung zwischen globalen und projektspezifischen Regeln
- keine unbeabsichtigten Commits, Pushes oder destruktiven Git-Aktionen

## Neues Projekt starten

1. Dieses Repository in GitHub unter **Settings > General > Template repository** als Vorlage markieren.
2. Über **Use this template** ein neues Repository erzeugen.
3. `PROJECT_SETUP.md` vollständig abarbeiten.
4. Projektdaten in `docs/ACTIVE_VERSION.md`, `docs/ARCHITECTURE.md` und `CLAUDE.md` ergänzen.
5. Den funktionierenden Ausgangsstand committen und pushen.
6. Einen geprüften Restore-Tag anlegen, bevor die erste grössere Änderung beginnt.

## Verbindliches Arbeitsprinzip

Der letzte geprüfte Stand bleibt erhalten. Neue Arbeiten erfolgen auf einem separaten Branch oder Worktree. Bereits gepushte Fehler werden per `git revert` rückgängig gemacht, nicht per Force-Push oder Umschreiben der Historie.

Siehe `docs/RESTORE.md` und `CLAUDE.md`.
