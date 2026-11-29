# Restore-Handbuch

## Grundsatz

Git/GitHub ist die dauerhafte Wiederherstellung. Claude-Code-Checkpoints sind nur eine zusätzliche kurzfristige Rückfallebene.

## A. Einzelne Datei aus sicherem Commit wiederherstellen

```bash
git restore --source=<SICHERER_COMMIT_ODER_TAG> -- <DATEIPFAD>
```

Danach Diff und Tests prüfen und als neuen Commit speichern.

## B. Gepushten fehlerhaften Commit rückgängig machen

```bash
git switch <BRANCH>
git pull --ff-only
git revert <FEHLERHAFTER_COMMIT>
git push origin <BRANCH>
```

Dadurch bleibt die Historie nachvollziehbar.

## C. Alten Stand sicher untersuchen

```bash
git switch -c restore/<bezeichnung> <SICHERER_COMMIT_ODER_TAG>
```

Der bisherige Branch wird nicht überschrieben.

## D. Uncommittierte Arbeit sichern

Bevor etwas riskant verändert wird:

```bash
git status
git diff > ../uncommitted-backup.patch
```

Alternativ einen ausdrücklich benannten Sicherungsbranch mit geprüftem Commit verwenden. Keine fremden Änderungen ungefragt committen.

## E. Claude-Code-Checkpoint

In derselben Claude-Code-Sitzung `/rewind` verwenden. Je nach Bedarf nur Code, nur Gespräch oder beides zurückstellen. Anschliessend immer `git status` und `git diff` prüfen.

Checkpoint-Grenzen beachten: Bash-, externe und parallele Änderungen können unvollständig erfasst sein.

## F. Verbotene Schnelllösungen

Ohne ausdrücklichen Einzelauftrag nicht verwenden:

```text
git reset --hard
git clean
git push --force
```

## Restore-Protokoll

Jede produktive Version in `docs/ACTIVE_VERSION.md` dokumentieren:

- Version
- Commit
- Restore-Tag
- Prüfsumme
- Teststatus
- Datum
