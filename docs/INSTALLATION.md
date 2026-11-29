# Veröffentlichen und aufs iPhone bringen

Die App ist eine einzelne Seite (`docs/index.html`). Es braucht keinen Mac, kein Xcode und keine Apple-ID.

## 1. Veröffentlichen (GitHub Pages, kostenlos für öffentliche Repositories)

1. Im Repository *Settings → Pages* öffnen.
2. *Source:* «Deploy from a branch», Branch wählen (`main` nach dem Mergen), Ordner `/docs`, *Save*.
3. Nach etwa einer Minute steht oben die Adresse, hier `https://sebastiankch.github.io/KingsSolfeggio/`.

Alternative ohne öffentliches Repository: Den Ordner mit `index.html` (und, für Symbol und Name, `manifest.webmanifest` und `icons/`) auf einen beliebigen Webspace legen, zum Beispiel per Netlify Drop. Eine einzeln hochgeladene `index.html` funktioniert, hat aber kein eigenes Symbol.

## 2. Aufs iPhone

1. Die Adresse in Safari öffnen (oder den QR-Code aus `docs/qr/` scannen).
2. *Teilen → Zum Home-Bildschirm → Hinzufügen*. Auf dem iPhone kann eine Webseite das nicht selbst auslösen; die App zeigt die Schritte im Teilen-Fenster (Symbol im Footer).
3. Die App öffnet danach ohne Adressleiste.

## 3. Aktualisieren

Neue Versionen erscheinen, sobald sie ausgeliefert sind. Die App fragt beim Öffnen und nach längerer Pause nach und lädt sich selbst neu, nie mitten in einer Sitzung. Hast du eine alte Version ohne diese Funktion, einmal manuell neu laden.

## 4. Schnelltest

Siehe `docs/TESTING.md`.

## Fehlersuche

- Kein Ton: Lautstärke am iPhone und in der App prüfen; der Stummschalter spielt bei Web-Audio keine Rolle, aber kleine Lautsprecher geben tiefe Töne unter etwa 150 Hz kaum wieder (Kopfhörer nutzen).
- Ton stoppt bei gesperrtem Bildschirm: Safari beendet Webton manchmal; das ist nicht garantiert zu verhindern.
- Lesezeichen oder Home-Bildschirm zeigt den alten Namen: einmal entfernen und neu anlegen.
