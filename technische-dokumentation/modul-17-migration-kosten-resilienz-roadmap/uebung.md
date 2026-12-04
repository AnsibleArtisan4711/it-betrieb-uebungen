# Übung zu Modul 17 - Migration, Kosten, Resilienz und Roadmap

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 2 |
| **Dauer laut Skript** | 15 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Ist-Analyse und Migration planen
- Kosten und Nutzen vergleichen
- eine Roadmap bauen

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

**ROT** steht für redundant, veraltet (outdated), trivial. Für jedes Objekt entscheidet man: übernehmen, überarbeiten oder nicht übernehmen (archivieren oder löschen). **RTO:** wie schnell wieder verfügbar. **RPO:** wie viel Änderungsstand verloren gehen darf.

## Aufgaben

**Aufgabe 1 (leicht).** Erklären Sie die Begriffe RTO und RPO in eigenen Worten und nennen Sie für ein selten geändertes Handbuch und für eine tägliche Betriebsübersicht je einen plausiblen RPO-Wert mit Begründung.

**Aufgabe 2 (leicht).** Was bedeutet ROT in der Ist-Analyse, und welche drei Entscheidungen kann man für ein Objekt in einer Migration treffen?

**Aufgabe 3 (mittel).** Ein Unternehmen vergleicht zwei Werkzeuge nur nach dem Lizenzpreis. Nennen Sie vier weitere Kostenarten und zwei Nutzenarten, die im Kostenmodell fehlen, und erklären Sie, warum die Nutzenseite nur als Spanne ausgewiesen werden sollte.

**Aufgabe 4 (mittel, Code).** Schreiben Sie ein Skript, das aus einer CSV-Datei mit den Spalten `titel`, `archiviert_am` und `frist_jahre` ausgibt, welche Dokumente innerhalb der nächsten 180 Tage ihr Fristende erreichen. Behandeln Sie den 29. Februar als Archivierungsdatum.

**Aufgabe 5 (mittel, Code).** Ergänzen Sie die Bewertung aus der Einheit zur Konsolidierung um eine Sensitivitätsprüfung. Ändern Sie das Gewicht der Aufbewahrung von 2 auf 1 und von 2 auf 3 und geben Sie jeweils die Rangfolge aus.

**Aufgabe 6 (anspruchsvoll, Code).** Erweitern Sie die Roadmap-Planung so, dass eine Aufgabe, die in keine Phase passt, mit der Angabe ausgegeben wird, wie viele Stunden Kapazität insgesamt fehlen.

**Aufgabe 7 (anspruchsvoll, Code).** Schreiben Sie ein Skript, das aus dem Protokoll des Review-Prozesses die Dokumente nennt, bei denen dieselbe Person alle Schritte allein durchgeführt hat.

**Aufgabe 8 (anspruchsvoll).** Entwerfen Sie für ein Unternehmen mit 400 Mitarbeitenden eine 30-60-90-Tage-Roadmap mit sechs Aufgaben (Aufwand, Abhängigkeiten, Ergebnis) und begründen Sie, welche Aufgabe Sie als Schnellerfolg im ersten Monat wählen und welche Kennzahl den Erfolg nach 90 Tagen zeigt.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Beide Begriffe in Alltagssprache.
2. Je Dokumentart einen RPO mit Begründung.

### Zu Aufgabe 2

1. ROT auflösen.
2. Drei Entscheidungen mit Beispiel.

### Zu Aufgabe 3

1. Kosten sammeln (Einführung, Migration, Schulung, Betrieb).
2. Zwei Nutzenarten.
3. Erklären, warum Annahmen eine Spanne ergeben.

### Zu Aufgabe 4

1. Testdatei mit den drei Spalten, darunter 29. Februar.
2. Fristende berechnen und die Regel für Nicht-Schaltjahre festlegen.
3. Fenster 180 Tage filtern.
4. Zwei Fälle von Hand prüfen.

### Zu Aufgabe 5

1. Bewertung aus 17.4 übernehmen.
2. Gewicht Aufbewahrung 1, 2, 3 durchlaufen.
3. Rangfolgen nebeneinander ausgeben.
4. Deute, ob das Ergebnis stabil ist.

### Zu Aufgabe 6

1. Roadmap-Planung aus 17.8 übernehmen.
2. Nicht passende Aufgaben sammeln.
3. Fehlende Stunden insgesamt berechnen und ausgeben.
4. Fall mit genügend Kapazität testen.

### Zu Aufgabe 7

1. Protokoll aus 17.13 als Datei.
2. Je Dokument die Menge der handelnden Personen bilden.
3. Nur Dokumente mit genau einer Person und mehreren Schritten melden.
4. Mit Gegenbeispiel testen.

### Zu Aufgabe 8

1. Sechs Aufgaben mit Aufwand, Abhängigkeit, Ergebnis.
2. Auf 30, 60, 90 Tage verteilen.
3. Schnellerfolg und Erfolgskennzahl begründen.

### Zusatzfall

Das Dokumentationssystem fällt aus. Welche drei Dokumente müssen trotzdem erreichbar sein, und wo?

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Was bedeutet RPO?
2. Was ist ROT?
3. Warum Nutzen als Spanne?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Der höchstens tragbare Verlust an Änderungsstand, als Zeit.
2. Redundante, veraltete und triviale Inhalte.
3. Er beruht auf unsicheren Annahmen.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
