# KingsSolfeggio

Eine ruhige Web-App für das iPhone (und jeden Browser), die exakte Frequenzen als reinen Sinuston abspielt: zum Runterkommen, Einschlafen, Loslassen und für kurze Pausen zwischendurch. Eine einzelne Seite, kein Abo, keine Werbung, kein Konto.

## Die Idee

In einer hektischen Zeit fällt es vielen schwer, abzuschalten, ohne erst lange einzustellen, nachzuschlagen oder zu entscheiden. KingsSolfeggio nimmt das ab:

- **Ein Tipp statt Einstellen.** Ein Profil wählt Ton, Dauer und Atemrhythmus passend aus und startet sofort.
- **Nicht raten müssen.** Jede Frequenz erklärt sich selbst: Du siehst zuerst, wofür sie überliefert steht («Loslassen», «Wohlgefühl», «Neuanfang»), die Zahl steht klein dabei. Der Timer schlägt die passende Dauer vor.
- **Atmen als Anker.** Eine Kurve zeigt Ein- und Ausatmen, Sterne zeigen den Wechsel. Du musst nicht zählen.
- **Alles echt und einfach.** Jeder Ton entsteht live auf deinem Gerät als reiner Sinus in genau der gewählten Frequenz, ohne Aufnahmen. Ohne Konto, ohne Datenerfassung, nach dem Laden auch ohne Internet.

Die Frequenzen sind kein medizinisches Heilmittel, sondern ein Entspannungsinstrument. Die Bedeutungen sind überlieferte Zuordnungen und nicht wissenschaftlich belegt; was hilft, sind vor allem Ruhe, Atem und Aufmerksamkeit.

> Ich freue mich, wenn es Menschen in dieser hektischen Zeit damit ein wenig besser geht.
>
> S.K. · energetische Grüsse

## Was die App kann

| Reiter | Inhalt |
|---|---|
| **Profile** | Sitzungen mit einem Tipp: **Overthinker**, **Nervenreset**, **Calm down**, **Einschlafen**, **Fokus**, **Meditation**. Dazu zwei Reisen mit Phasen, **Rucksack ablegen** (12 min) und **Emotional Release** (8 min), und unter «Sekunden» sechs kurze Impulse (Zentrierung, God Frequency, Reset, Release, Harmonie, Clear Mind) |
| **Solfeggio** | die neun Frequenzen 174, 285, 396, 417, 528, 639, 741, 852 und 963 Hz, gruppiert nach Einschlafen, Ausgleich und Fokus |
| **Gehirn** | Delta, Theta, Alpha, Beta und Gamma als hörbarer Takt, binaural (Kopfhörer) oder isochron (auch über Lautsprecher) |
| **Engel** | Engelszahlen von 111 bis 1111 mit ihrer symbolischen Bedeutung |
| **Atem** | ruhige Frequenzen mit Atemkurve (4 Sekunden ein, 6 Sekunden aus) |
| **Yoga** | fünf Abfolgen (Morgen, Abend, Flow, Tief, Kurz) mit sanften Übergängen, Klangschale zur Einleitung, Seufzern und einem Gong am Ende |
| **Mehr** | eigene Frequenz (20 bis 20 000 Hz), Naturklänge (Vögel, Wald, Wiese, nachgebildet) und Hinweise |

Das Symbol oben links an der Figur wechselt die **Ansicht**: feine Figur, Kymatik-Kugel (ein berechnetes Wellenmuster je Frequenz, es atmet mit und pulsiert im Takt) oder beides. Mit dem **«i»** öffnet sich zu jedem Bereich eine Erklärung («Was bringt dir das?»), mit **Plus und Minus** klappt das Menü ein, damit die Figur und die Atemkurve mehr Platz bekommen. Der Timer steht auf «Auto» (empfohlene Dauer je Frequenztyp), blendet am Ende sanft aus und lässt sich fest einstellen.

## So nutzt du sie

1. Link in Safari öffnen oder den QR-Code scannen (`docs/qr/`).
2. Über das Teilen-Symbol im Footer: *Zum Home-Bildschirm* hinzufügen, dann öffnet die App ohne Adressleiste.
3. Einen Reiter wählen, eine Karte tippen, zurücklehnen. Nochmals tippen stoppt.

Bei gesperrtem Bildschirm kann Safari den Ton beenden; das ist nicht garantiert. Kleine Lautsprecher geben tiefe Töne leise wieder, mit Kopfhörern klingt es besser (für binaurale Töne nötig).

## Datenschutz

Alles läuft auf deinem Gerät, gespeichert werden nur deine Einstellungen im Browser. Einzige Netzwerkanfrage: Die App fragt beim Öffnen und nach längerer Pause bei derselben Seite nach, ob es eine neue Version gibt (meist antwortet der Server nur «unverändert»), und lädt sich dann neu, nie mitten in einer Sitzung.

## Für Entwicklerinnen und Entwickler

| Pfad | Inhalt |
|---|---|
| `docs/index.html` | die gesamte App (Seite, Gestaltung, Programm), ohne Bibliotheken |
| `docs/manifest.webmanifest`, `docs/icons/` | Name, Vollbildmodus und Symbole für den Home-Bildschirm |
| `docs/qr/` | QR-Code mit Figur |
| `docs/INSTALLATION.md` | Veröffentlichen (GitHub Pages) und aufs iPhone bringen |
| `docs/ARCHITECTURE.md` | Architektur |
| `docs/` | übrige Projektdokumente (Changelog, Entscheidungen, Tests, Restore, aktive Version) |

Veröffentlicht wird über GitHub Pages (*Settings → Pages → Branch wählen, Ordner `/docs`*). Die Version steht im Footer als `v<Major.Minor.Patch>.<Datum>` und hat ihre einzige Quelle in `APP_VERSION` und `APP_DATE` in `docs/index.html`.

Eine frühere native iPhone-App (SwiftUI, Xcode) wurde entfernt; sie bleibt in der Git-Historie (siehe `docs/DECISIONS.md`).

Arbeitsregeln für Claude Code: `CLAUDE.md`. Wiederherstellung: `docs/RESTORE.md`.
