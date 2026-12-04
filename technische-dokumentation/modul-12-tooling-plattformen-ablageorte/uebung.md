# Übung zu Modul 12 - Tooling, Plattformen und Ablageorte

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 2 |
| **Dauer laut Skript** | 8 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Ablageorte nach Zweck wählen
- Metadaten und Labels festlegen
- Suche auswerten

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

Für jede Information gibt es ein **maßgebliches System**. Wiki für gemeinsames Arbeitswissen, Dokumentbibliothek für Dateien mit Metadaten, DMS für Aufbewahrung und Nachweis, Repository für textbasierte, geprüfte Dokumente. Produktfunktionen ändern sich: vor Entscheidungen beim Hersteller nachlesen.

## Aufgaben

**Aufgabe 1.** *(leicht)* Erklären Sie den Begriff „maßgebliches System“ und warum er für die Governance einer Tool-Landschaft zentral ist.

**Aufgabe 2.** *(leicht)* Worin unterscheiden sich Aufbewahrungsrichtlinie und Aufbewahrungslabel in SharePoint (nach der Herstellerdokumentation)? Wann ist welches geeigneter?

**Aufgabe 3.** *(leicht bis mittel)* Nennen Sie je zwei Dokumentarten, die in ein Wiki, in eine Dokumentbibliothek, in ein DMS und in ein Repository gehören, und begründen Sie die Wahl.

**Aufgabe 4.** *(mittel)* Entwerfen Sie für eine Dokumentbibliothek „Richtlinien“ ein Metadatenmodell (Spalten, Pflicht oder freiwillig, erlaubte Werte) und ein Namensschema.

**Aufgabe 5.** *(mittel)* Entwerfen Sie ein Label-Vokabular mit zwölf Labels für einen Confluence-Bereich Betrieb und legen Sie Regeln für neue Labels fest.

**Aufgabe 6.** *(mittel, praktisch)* Erweitern Sie das Bibliotheksprüfskript um eine Regel, die Dokumente mit Status „freigegeben“ meldet, deren Aufbewahrung leer ist, mit einer eigenen, schärferen Meldung.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das Suchskript um eine Ausgabe der Anfragen ohne Treffer in eine Datei `nulltreffer.txt`, einmal je Anfrage mit Anzahl, und lesen Sie das Ergebnis nach drei zusätzlichen Testanfragen aus.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Ein Bereich meldet: „Unsere Dokumentation ist ein Chaos, wir wollen Confluence durch SharePoint ersetzen.“ Prüfen Sie die Aussage mit der Methode aus dem Abschnitt Tool-Troubleshooting und formulieren Sie eine Empfehlung.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Definiere den Begriff.
2. Zeige an einem Beispiel, was ohne Festlegung passiert.

### Zu Aufgabe 2

1. Lies 12.2 und die dort genannte Herstellerquelle.
2. Stelle Richtlinie und Label gegenüber.
3. Je ein Anwendungsfall.

### Zu Aufgabe 3

1. Vier Spalten, je zwei Dokumentarten.
2. Je Eintrag Begründung über Eigenschaften.

### Zu Aufgabe 4

1. Spalten mit Pflicht und erlaubten Werten.
2. Namensschema mit zwei Beispielen.
3. Prüfe, ob eine Person es ohne Rückfrage ausfüllen kann.

### Zu Aufgabe 5

1. Zwölf Labels in Gruppen.
2. Regel für neue Labels: wer, wann, wie zusammengeführt.

### Zu Aufgabe 6

1. Bibliotheksprüfskript aus 12.2 übernehmen.
2. Bedingung Status freigegeben und Aufbewahrung leer.
3. Schärfere Meldung.
4. Testdatei mit beiden Fällen.

### Zu Aufgabe 7

1. Suchskript aus 12.7 übernehmen.
2. Anfragen ohne Treffer zählen.
3. In `nulltreffer.txt` schreiben.
4. Drei Testanfragen ausführen und Datei lesen.

### Zu Aufgabe 8

1. Vorgehen aus 12.8 anwenden: Symptome sammeln.
2. Frage: Liegt es am Werkzeug oder an Regeln und Pflege?
3. Empfehlung mit Prüfschritt vor jeder Migration.

### Zusatzfall

Dasselbe Handbuch liegt als Anhang in Tickets, im Wiki und auf dem Netzlaufwerk. Räume auf dem Papier auf.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Was ist ein maßgebliches System?
2. Was zeigt eine Nulltreffer-Liste?
3. Löst ein Werkzeugwechsel fehlende Zuständigkeit?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Der verbindliche Ort für eine Information.
2. Fehlende Inhalte oder unpassende Wörter.
3. Nein.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
