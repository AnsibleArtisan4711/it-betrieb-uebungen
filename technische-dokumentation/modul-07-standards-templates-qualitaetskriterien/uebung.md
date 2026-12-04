# Übung zu Modul 07 - Standards, Templates und Qualitaetskriterien

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 8,75 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Standard, Vorlage und Checkliste unterscheiden
- prüfbare Regeln formulieren
- Vorgaben automatisch kontrollieren

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

Ein **Standard** legt fest, was gelten muss, eine **Vorlage** macht es leicht, eine **Checkliste** prüft es. Eine Regel ist nur brauchbar, wenn zwei Prüfende zum selben Ergebnis kommen.

## Aufgaben

**Aufgabe 1.** *(leicht)* Nennen Sie die fünf Bausteine eines Dokumentationsstandards und erklären Sie, warum ein Standard kurz bleiben sollte.

**Aufgabe 2.** *(leicht)* Worin besteht der Unterschied zwischen allgemeinen und artspezifischen Mindestinhalten? Nennen Sie je drei Beispiele.

**Aufgabe 3.** *(leicht bis mittel)* Warum ist „Schreibe klar und verständlich“ keine brauchbare Schreibregel? Formulieren Sie drei prüfbare Alternativen.

**Aufgabe 4.** *(mittel)* Entwerfen Sie eine Vorlage für eine „Anleitung“ mit Metadatenkopf, vier Pflichtabschnitten und Hinweiskommentaren.

**Aufgabe 5.** *(mittel)* Erstellen Sie eine Review-Checkliste mit höchstens acht Punkten für ein Runbook. Jeder Punkt muss sich mit ja oder nein beantworten lassen.

**Aufgabe 6.** *(mittel, praktisch)* Erweitern Sie das Schreibregel-Skript um eine Regel, die Sätze meldet, die mit „Es“ beginnen und das Wort „wird“ enthalten (Hinweis auf Passiv).

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Schreiben Sie ein Skript, das in einem Verzeichnis alle Markdown-Dateien prüft, ob im Metadatenkopf (zwischen zwei `---`-Zeilen) die Felder `titel`, `owner` und `status` vorhanden sind.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* In einer Organisation nutzen nur zwei von zehn Teams die Dokumentvorlagen. Beschreiben Sie, wie Sie die Ursachen ermitteln, und entwerfen Sie drei Maßnahmen mit einem Erfolgskriterium.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Notiere die fünf Bausteine aus 7.1.
2. Schätze, wie viele Seiten jemand tatsächlich liest.
3. Begründe die Kürze damit.

### Zu Aufgabe 2

1. Lies 7.3.
2. Je drei Beispiele in zwei Spalten.
3. Nenne, was nur ein Runbook braucht.

### Zu Aufgabe 3

1. Prüfe den Satz: Wie würde man ihn messen?
2. Schreibe drei Regeln mit Zahl oder Ja-Nein.
3. Gib je ein Gut- und Schlechtbeispiel.

### Zu Aufgabe 4

1. Metadatenkopf mit Feldern.
2. Vier Pflichtabschnitte.
3. Hinweiskommentare, die beim Ausfüllen helfen.
4. Probeweise ausfüllen.

### Zu Aufgabe 5

1. Höchstens acht Punkte.
2. Jeden als Frage mit Ja oder Nein.
3. An einem eigenen Runbook testen und unklare Punkte schärfen.

### Zu Aufgabe 6

1. Übernimm das Schreibregel-Skript aus 7.4.
2. Sätze trennen, Anfang „Es“ und Wort „wird“ prüfen.
3. Testdateien: ein Treffer, ein Nichttreffer.
4. Notiere Fehlalarme.

### Zu Aufgabe 7

1. Testordner mit vollständigen und unvollständigen Dateien.
2. Text zwischen den zwei `---`-Zeilen auslesen.
3. Fehlende Felder je Datei ausgeben.
4. Datei ganz ohne Kopf testen.

### Zu Aufgabe 8

1. Fragen an Teams mit und ohne Vorlage formulieren.
2. Ursachen gruppieren.
3. Drei Maßnahmen, ein Erfolgskriterium mit Zielwert und Termin.

### Zusatzfall

Ein Team füllt Pflichtfelder mit „n/a“. Was änderst du an Vorlage oder Prüfung?

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Warum scheitert „klar schreiben“ als Regel?
2. Was macht eine Vorlage?
3. Was gehört in jeden Metadatenkopf?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Sie ist nicht prüfbar.
2. Sie erleichtert, den Standard einzuhalten.
3. Mindestens Titel, Owner, Status.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
