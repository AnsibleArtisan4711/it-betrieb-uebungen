# Übung zu Modul 14 - Review, Aktualitaet und Lifecycle Management

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 8,75 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- den Lebenszyklus steuern
- Veraltung erkennen
- Erinnerungen und Archivierung planen

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

**Review-Termin:** wann geprüft wird. **Ablaufdatum:** ab wann man sich nicht mehr verlassen soll. Signale für Veraltung sind Hinweise, keine Beweise. Archivieren heißt: auffindbar für Nachweise, deutlich als ungültig gekennzeichnet.

## Aufgaben

**Aufgabe 1.** *(leicht)* Nennen Sie die acht Phasen des Dokumentenlebenszyklus und ordnen Sie jeder Phase eine verantwortliche Rolle zu.

**Aufgabe 2.** *(leicht)* Worin unterscheiden sich Review-Termin und Ablaufdatum? Warum braucht man beides?

**Aufgabe 3.** *(leicht bis mittel)* Nennen Sie je zwei Beispiele für Änderungs-, Referenz-, Nutzungs- und Personensignale der Obsoleszenz. Warum sind sie keine Beweise?

**Aufgabe 4.** *(mittel)* Entwerfen Sie ein Stufenmodell für das Ablaufdatum eines Notfallplans (Warnfrist, Banner, Herabstufung) und begründen Sie die Fristen.

**Aufgabe 5.** *(mittel)* Formulieren Sie den Text einer gebündelten Owner-Erinnerung für drei Dokumente, davon eines überfällig. Er soll konkret sein und die nötige Handlung benennen.

**Aufgabe 6.** *(mittel, praktisch)* Erweitern Sie das Pflegeskript um eine Prüfung, die Markdown-Dateien meldet, in denen eine Überschrift der ersten Ebene (eine Zeile mit `# `) fehlt oder mehrfach vorkommt.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das Kalenderskript so, dass jedes Ereignis eine Erinnerung sieben Tage vorher auslöst (Baustein `VALARM` im iCalendar-Format), und prüfen Sie die Datei mit einem Kalenderprogramm Ihrer Wahl.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* In einer Organisation sind 60 Prozent aller Dokumente überfällig, die Owner klagen über fehlende Zeit. Entwerfen Sie einen Sanierungsplan über zwei Quartale, der Priorisierung, Entlastung durch Archivierung, Verantwortlichkeiten und Kennzahlen enthält.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Acht Phasen aus 14.1 aufschreiben.
2. Je Phase eine Rolle und ein Ergebnis.

### Zu Aufgabe 2

1. Je ein Satz zur Wirkung.
2. Fall nennen, in dem nur eines von beiden nicht reicht.

### Zu Aufgabe 3

1. Vier Spalten mit je zwei Beispielen.
2. Je Spalte einen Fehlalarm nennen.

### Zu Aufgabe 4

1. Stufen mit Tagen vor und nach Ablauf.
2. Bannertext schreiben.
3. Fristen mit dem Risiko im Notfall begründen.

### Zu Aufgabe 5

1. Betreff mit Anzahl.
2. Je Dokument Name, Frist, Handlung, Link-Platzhalter.
3. Überfälliges zuerst.

### Zu Aufgabe 6

1. Pflegeskript aus 14.5 übernehmen.
2. Zeilen zählen, die mit `# ` beginnen, Codeblöcke ausnehmen.
3. Null oder mehr als eine melden.
4. Drei Testdateien.

### Zu Aufgabe 7

1. Kalenderskript aus 14.2 übernehmen.
2. In jedes Ereignis `VALARM` mit 7 Tagen Vorlauf einfügen.
3. Datei in einen **Testkalender** importieren.
4. Erinnerung prüfen, Kalender löschen.

### Zu Aufgabe 8

1. Bestand nach Risiko ordnen.
2. Archivierungskandidaten zuerst entfernen.
3. Owner mit Zeitbudget.
4. Quartalsziele und Kennzahlen.

### Zusatzfall

Ein Owner hat das Unternehmen verlassen. Beschreibe, wer seine Dokumente bis wann übernimmt.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Ist ein langes ungeändertes Dokument sicher veraltet?
2. Wozu ein Ablaufdatum?
3. Was bleibt beim Archivieren wichtig?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Nein, nur ein Hinweis.
2. Damit man ungeprüften Inhalten nicht blind folgt.
3. Kennzeichnung und Auffindbarkeit.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
