# Übung zu Modul 03 - Strukturierung, Gliederung und Informationsdesign

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 15,5 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Inhalte in eigenständige Topics gliedern
- Ablage, Namen und Metadaten festlegen
- Regeln automatisch prüfen

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

**Concept** erklärt, **Task** leitet an, **Reference** listet auf. Ein Topic ist eigenständig, wenn man es ohne die Nachbarseiten versteht. **Umgekehrte Pyramide:** das Wichtigste zuerst. **Taxonomie** ist die vereinbarte Ordnung der Begriffe.

## Aufgaben

**Aufgabe 1.** *(leicht)* Nennen Sie die fünf Strukturprinzipien und erklären Sie das Prinzip der umgekehrten Pyramide an einem Beispiel aus der Betriebsdokumentation.

**Aufgabe 2.** *(leicht)* Woran erkennt man, dass ein Modul wirklich eigenständig ist? Nennen Sie drei Prüffragen und eine Formulierung, die ein Modul unbrauchbar für die Wiederverwendung macht.

**Aufgabe 3.** *(leicht bis mittel)* Ordnen Sie die folgenden Topic-Titel dem Typ Concept, Task oder Reference zu und verbessern Sie die Titel, die schlecht gewählt sind: (a) „Backups“, (b) „Backup einrichten“, (c) „Konfigurationsparameter der Sicherung“, (d) „Warum wir inkrementell sichern“.

**Aufgabe 4.** *(mittel)* Schreiben Sie für zwei selbst gewählte Dokumente einen Alternativtext und eine Bildbeschriftung für ein Architekturdiagramm und für ein Balkendiagramm mit Störungszahlen pro Quartal. Orientieren Sie sich an den Hinweisen aus der Nachrecherche.

**Aufgabe 5.** *(mittel)* Entwerfen Sie eine Ablagestruktur (Verzeichnisbaum, maximal 3 Ebenen) für ein Team mit drei Systemen und zwei Prozessen. Begründen Sie die Wahl des ersten Ordnungsmerkmals.

**Aufgabe 6.** *(mittel, praktisch)* Schreiben Sie ein Skript, das alle Markdown-Dateien eines Verzeichnisses findet, deren Name nicht der Konvention `art-system-thema.md` folgt (Kleinbuchstaben, Bindestriche) und die Zahl der Verstöße ausgibt.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das Metadaten-Validierungsskript um zwei Regeln: Das Feld `stand` darf nicht in der Zukunft liegen, und bei `status: freigegeben` muss ein Feld `reviewer` belegt sein.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Ein Wiki mit 400 Seiten soll neu strukturiert werden. Entwerfen Sie ein Vorgehen mit Bestandsaufnahme, Card Sorting, Taxonomie, Metadatenmodell und Migration. Nennen Sie je Schritt ein Ergebnis und ein Risiko.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Notiere die fünf Prinzipien aus 3.1.
2. Nimm einen Störungsfall.
3. Schreibe zuerst die Handlung, dann Einzelheiten, dann Hintergrund.

### Zu Aufgabe 2

1. Lies 3.2 und 3.3.
2. Formuliere drei Ja-Nein-Prüffragen.
3. Teste sie an einem eigenen Absatz mit Verweisen wie „siehe oben“.

### Zu Aufgabe 3

1. Entscheide je Titel den Typ.
2. Prüfe, ob der Titel sagt, was man danach kann oder weiß.
3. Verbessere die schwachen Titel.

### Zu Aufgabe 4

1. Wähle die zwei Diagramme.
2. Alternativtext: Was ist die Aussage, nicht wie sieht es aus?
3. Bildunterschrift mit Nummer, Inhalt und Stand.
4. Lies den Alternativtext jemandem ohne das Bild vor.

### Zu Aufgabe 5

1. Wähle das erste Ordnungsmerkmal (System, Prozess oder Art).
2. Zeichne den Baum mit höchstens drei Ebenen.
3. Probiere: Wo läge ein Dokument, das zwei Systeme betrifft?

### Zu Aufgabe 6

1. Lege einen Testordner mit zwei richtigen und drei falschen Namen an.
2. Schreibe die Regel als regulären Ausdruck.
3. Gib Verstöße und Anzahl aus (Namensregel siehe 3.14).
4. Prüfe Umlaute und Großbuchstaben.

### Zu Aufgabe 7

1. Übernimm das Validierungsskript aus 3.12.
2. Ergänze die Datumsregel mit dem heutigen Datum.
3. Ergänze die Reviewer-Regel.
4. Teste je Regel einen Gut- und einen Schlechtfall.

### Zu Aufgabe 8

1. Fünf Zeilen anlegen: Bestand, Card Sorting, Taxonomie, Metadaten, Migration.
2. Je Zeile Ergebnis, Risiko, Verantwortliche.
3. Plane eine Probemigration mit 20 Seiten.

### Zusatzfall

Drei Teams nennen dasselbe „Rechner“, „Client“ und „Endgerät“. Lege eine Vorzugsbenennung und den Umgang mit den anderen fest.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Was ist die umgekehrte Pyramide?
2. Warum ist „wie oben beschrieben“ schädlich?
3. Welcher Typ ist „Backup einrichten“?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Das Wichtigste steht zuerst.
2. Das Modul ist dann nicht eigenständig wiederverwendbar.
3. Task.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
