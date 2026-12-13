# Vier Ecken: Großlandschaften Österreichs – Anleitung

## Was ist in diesem Paket?

| Datei | Wofür |
|---|---|
| `index.html` | Das ganze Spiel (Schul-Logo ist schon eingebaut) |
| `supabase-setup.sql` | Einrichtung der Supabase-Datenbank |
| `ANLEITUNG.md` | Diese Anleitung |

## Adresse für die Kinder

**https://andreagrasboeck-msksl.github.io/vier-ecken/**

Mehrere Klassen gleichzeitig: `?klasse=3a` anhängen, z. B. `https://andreagrasboeck-msksl.github.io/vier-ecken/?klasse=3a`.
Jede Klasse hat dann ihr eigenes Spiel mit eigener Rangliste.

Tipp für die iPads: Seite in Safari öffnen → Teilen → **„Zum Home-Bildschirm“**. Dann startet das Spiel wie eine App mit dem Schul-Logo.

## Wo liegt was?

| Was | Wo |
|---|---|
| Website (GitHub Pages) | GitHub-Projekt `andreagrasboeck-msksl/vier-ecken`, Datei `index.html` |
| Live-Datenbank (Supabase) | Supabase-Projekt `vier-ecken` (Region Europa), Anmeldung mit GitHub |
| Datenbank-Einrichtung | `supabase-setup.sql` (wurde schon ausgeführt, nur für den Notfall) |

Alle Anmeldungen laufen über das GitHub-Konto **andrea.grasboeck@msksl.at**.

**Wichtig – Supabase pausiert:** Im Gratis-Tarif wird ein Supabase-Projekt nach etwa **einer Woche ohne Nutzung** pausiert.
Dann verbindet sich das Spiel nicht (roter Punkt oben links). Lösung: auf <https://supabase.com/dashboard> mit GitHub anmelden,
Projekt `vier-ecken` öffnen und **„Restore project“** klicken. Nach 1–2 Minuten geht es wieder.
Am besten am Vortag einer Stunde kurz die Seite öffnen und prüfen, ob der Punkt grün ist.

## Ändern

Im GitHub-Projekt auf `index.html` → Stift-Symbol (Bearbeiten) → ganz oben im Skript ändern → **Commit changes**.
Nach ca. 1 Minute ist die Website aktualisiert. Ganz oben stehen:
- `ZONES`: Namen, Farben, Symbole und welche Großlandschaft in welcher Ecke steht (`tl` oben links, `tr` oben rechts, `bl` unten links, `br` unten rechts, `c` Mitte).
- `COLORS`: die 10 Figurenfarben.
- `TEACHER_NAME`: der Name für den Lehrerbereich.
- `SUPABASE_URL` / `SUPABASE_KEY`: die Verbindung zur Datenbank. Sind beide leer, läuft das Spiel im Demo-Modus
  (funktioniert dann nur zwischen Tabs im selben Browser).

## So läuft eine Stunde

1. Kinder öffnen den Link, geben ihren Namen ein und wählen eine Farbe. Ihre Figur steht dann im Gang.
2. Du meldest dich als **Andrea Grasböck** an (am besten am Beamer-Gerät).
3. Frage mündlich stellen → **„▶ Frage 1 starten“**.
4. Die Kinder tippen auf eine Ecke oder die Mitte. Ihre eigene Figur läuft sofort hin. Bis zur Auflösung dürfen sie noch wechseln.
   Die anderen sehen nur ein ✓ beim Namen, aber nicht wohin.
5. Im Lehrerbereich siehst du „10 von 15 haben abgestimmt“ und die Namen, die noch fehlen.
6. Haben alle abgestimmt, wird nach 3 Sekunden **automatisch aufgelöst** (so kann auch das letzte Kind noch wechseln): Alle Figuren laufen gleichzeitig in ihre Ecken.
   Mit **„Jetzt auflösen“** geht es auch früher.
7. Du tippst auf die **richtige Großlandschaft**. Die Ecke wird grün, die Figuren dort jubeln.
   Jedes Kind sieht auf seinem Tablet „Richtig!“ oder „Leider falsch“.
8. **„▶ Frage 2 starten“** → alle gehen zurück in den Gang.

Die **Rangliste** siehst nur du (im Lehrerbereich). Hast du dich bei der richtigen Antwort vertippt, kannst du sie einfach ändern.
Die Punkte werden dann neu berechnet.

**Lehrerbereich ein-/ausblenden:** Knopf „Lehrerbereich“ oben rechts (praktisch am Beamer).
**Neu beginnen:** „Punkte & Fragen zurücksetzen“ (Kinder bleiben angemeldet) oder „Alles löschen“.
**Kind entfernen:** ✕ neben dem Namen (z. B. wenn ein Tablet ausfällt und sonst nie automatisch aufgelöst würde).

Lädt ein Kind die Seite neu oder meldet sich mit **demselben Namen** wieder an, bekommt es seine Figur und seine Punkte zurück.

## Gut zu wissen (Sicherheit)

- Der Lehrer-Login ist **nur der Name**, kein Passwort. Ein Kind, das „Andrea Grasböck“ eintippt, kommt also auch in den Lehrerbereich.
  Wenn das ein Problem wird, kann man zusätzlich eine PIN einbauen.
- Die Datenbank ist offen: Wer den Link kennt, kann mitspielen. Für ein Klassenspiel ist das in Ordnung.
  Gespeichert werden nur Vornamen, Farben und die Antworten.
