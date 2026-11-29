# Einmalige Einrichtung eines neuen Projekts

## 1. Platzhalter ersetzen

In `CLAUDE.md` ersetzen:

- `[PROJEKTZWECK]`
- `[HAUPTDATEI_ODER_STARTPUNKT]`
- `[BUILD_BEFEHL_ODER_KEIN_BUILD]`
- `[TEST_BEFEHL]`
- `[GESCHUETZTE_BEREICHE]`
- `[VERSIONSSCHEMA]`

Danach `docs/ARCHITECTURE.md` und `docs/ACTIVE_VERSION.md` ergänzen.

## 2. Ersten sicheren Stand erstellen

```bash
git add -A
git commit -m "Initial geprüfter Projektstand"
git push -u origin main
git tag -a restore/initial -m "Geprüfter Ausgangsstand"
git push origin restore/initial
```

## 3. Branch-Schutz in GitHub

Empfohlen für `main`:

- Pull Request vor Merge verlangen
- Statusprüfungen verlangen
- Force-Pushes blockieren
- Löschen des Branches blockieren

## 4. Neue Änderung beginnen

```bash
git switch main
git pull --ff-only
git switch -c feature/<kurzer-name>
```

Optional mit separatem Worktree:

```bash
git worktree add ../wt-<kurzer-name> -b feature/<kurzer-name> main
```

## 5. Vor jeder grösseren Änderung

Windows PowerShell:

```powershell
./scripts/preflight-restore.ps1
```

Linux/macOS/Git Bash:

```bash
./scripts/preflight-restore.sh
```

## 6. Diese Datei danach entfernen

Wenn die Einrichtung abgeschlossen und geprüft ist, kann `PROJECT_SETUP.md` in einem eigenen Commit entfernt werden.
