# Übung zu Modul 16 - Kennzahlen, Audits und kontinuierliche Verbesserung

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 2 |
| **Dauer laut Skript** | 8,75 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Kennzahlen vollständig definieren
- Abdeckung und Compliance berechnen
- ein Probe-Audit planen

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

Eine Kennzahl braucht **Frage, Formel, Quelle, Owner, Zielbereich**; eine **Gegenkennzahl** verhindert, dass man sie auf Kosten anderer Ziele verbessert. **Coverage:** Ist das Pflichtdokument vorhanden? **Aktualität:** Ist es geprüft?

## Aufgaben

**Aufgabe 1.** *(leicht)* Nennen Sie die fünf Bestandteile, die eine Kennzahl im Katalog haben sollte, und erklären Sie, wozu eine Gegenkennzahl dient.

**Aufgabe 2.** *(leicht)* Worin unterscheiden sich Coverage Rate und Aktualitätsquote? Was misst die eine, was die andere?

**Aufgabe 3.** *(leicht bis mittel)* Erklären Sie die Stufenlogik eines Reifegradmodells und warum man Stufen nicht überspringen kann.

**Aufgabe 4.** *(mittel)* Definieren Sie für Ihre Organisation die Kennzahl „Review-Termintreue“ vollständig (Frage, Formel, Quelle, Owner, Zielbereich, Gegenkennzahl).

**Aufgabe 5.** *(mittel)* Legen Sie für drei Systemklassen (kritisch, mittel, unkritisch) fest, welche Pflichtdokumente gefordert sind, und berechnen Sie die Coverage Rate für eine Beispielliste mit sechs Systemen.

**Aufgabe 6.** *(mittel, praktisch)* Erweitern Sie das Coverage-Skript so, dass es zusätzlich die Gesamtquote über alle Stufen ausgibt.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das Compliance-Skript um eine Regel, die Dokumente mit Klasse „streng“ meldet, deren Prüfintervall länger als ein Jahr ist (Datei um die Spalte `letzte_pruefung` erweitern).

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Planen Sie ein Probe-Audit für Ihre Dokumentation: Kontrollen, Nachweise, Stichprobenumfang, Zeitplan, Befundliste und Überführung in den Verbesserungsbacklog.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Fünf Bestandteile aus 16.1 notieren.
2. Ein Beispiel für eine Gegenkennzahl.

### Zu Aufgabe 2

1. Beide als Bruch schreiben.
2. Beispiel mit hoher Coverage und niedriger Aktualität.

### Zu Aufgabe 3

1. Stufen aus 16.6 skizzieren.
2. Zeige, welche Voraussetzung eine übersprungene Stufe fehlen ließe.

### Zu Aufgabe 4

1. Alle sechs Angaben ausfüllen.
2. Formel mit Zahlenbeispiel testen.
3. Gegenkennzahl wählen.

### Zu Aufgabe 5

1. Pflichtdokumente je Klasse festlegen.
2. Sechs Systeme in eine Tabelle.
3. Coverage = vorhandene ÷ geforderte Pflichtdokumente × 100.

### Zu Aufgabe 6

1. Coverage-Skript aus 16.2 übernehmen.
2. Summen über alle Stufen bilden.
3. Gesamtquote aus den Summen rechnen, nicht als Mittel der Quoten.
4. Von Hand kontrollieren.

### Zu Aufgabe 7

1. Compliance-Skript aus 16.4 übernehmen.
2. Spalte `letzte_pruefung` ergänzen.
3. Klasse „streng“ mit Intervall über einem Jahr melden.
4. Fälle genau ein Jahr testen.

### Zu Aufgabe 8

1. Umfang und Kontrollen festlegen.
2. Stichprobe begründen.
3. Nachweise und Termine.
4. Befunde mit Owner in den Backlog.

### Zusatzfall

Die Aktualitätsquote springt über Nacht auf 100 Prozent. Welche Erklärung prüfst du zuerst?

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Wozu eine Gegenkennzahl?
2. Was misst Coverage nicht?
3. Was braucht jeder Audit-Befund?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Sie zeigt unerwünschte Nebenwirkungen.
2. Ob das Dokument richtig und aktuell ist.
3. Verantwortliche Person und Frist.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
