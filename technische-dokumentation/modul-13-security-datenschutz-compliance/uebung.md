# Übung zu Modul 13 - Security, Datenschutz und Compliance in Dokumenten

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 15,75 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Informationen klassifizieren und Zugriff begrenzen
- Geheimnisse und personenbezogene Daten erkennen
- Aufbewahrung rechnen

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

**Klassifizierung** sagt, wie schützenswert etwas ist; **Need-to-know**, wer es für seine Aufgabe braucht. Ein veröffentlichtes Geheimnis gilt als bekannt: **widerrufen und ersetzen**, nicht nur löschen. Rechtliche Angaben sind Lernstoff, keine Rechtsberatung; Fristen immer aktuell prüfen.

## Aufgaben

**Aufgabe 1.** *(leicht)* Nennen Sie die sechs Grundsätze nach Art. 5 DSGVO in eigenen Worten und geben Sie für zwei davon ein Beispiel aus der Dokumentation.

**Aufgabe 2.** *(leicht)* Warum ist es nicht ausreichend, ein Passwort aus einem Dokument zu löschen, nachdem es veröffentlicht wurde? Was muss zusätzlich geschehen?

**Aufgabe 3.** *(leicht bis mittel)* Worin unterscheiden sich Need-to-know-Prinzip und Klassifizierung? Erklären Sie an einem Beispiel, wie beide zusammenwirken.

**Aufgabe 4.** *(mittel)* Entwerfen Sie ein Klassifizierungsschema mit vier Stufen und geben Sie je Stufe an: zulässige Ablage, Weitergabe per E-Mail erlaubt oder nicht, Verschlüsselung erforderlich oder nicht.

**Aufgabe 5.** *(mittel)* Berechnen Sie: Ein Buchungsbeleg wurde zuletzt am 15.11.2026 bearbeitet. Bis wann ist er nach der in diesem Modul beschriebenen vereinfachten Regel (8 Jahre ab Ablauf des Kalenderjahres) aufzubewahren? Wie ändert sich das Ergebnis für einen Geschäftsbrief (6 Jahre)?

**Aufgabe 6.** *(mittel, praktisch)* Erweitern Sie den Geheimnisscanner um ein Muster für GitHub-ähnliche Token der Form `ghp_` gefolgt von mindestens 30 Buchstaben oder Ziffern, und testen Sie es mit einer Beispieldatei.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Schreiben Sie ein Skript, das eine CSV-Datei mit den Spalten person, rolle und austritt einliest und alle Personen meldet, deren Austrittsdatum in der Vergangenheit liegt, die aber noch in der Rollenzuordnung stehen.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Ein Unternehmen stellt fest, dass ein Betriebshandbuch mit Zugangsdaten zwei Jahre lang in einem für alle Mitarbeiter lesbaren Wiki lag. Skizzieren Sie das Vorgehen (Sofortmaßnahmen, Bewertung, Ursachenbehebung, Dokumentation) und nennen Sie, welche Stellen einzubinden sind.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Grundsätze aus 13.10 in eigenen Worten.
2. Zwei Beispiele aus Dokumentation.

### Zu Aufgabe 2

1. Nenne alle Orte, an denen der alte Wert noch liegt (Verlauf, Kopien, Suchindex).
2. Beschreibe Widerruf, Ersatz, Prüfung der Protokolle.

### Zu Aufgabe 3

1. Definiere beides.
2. Ein Beispiel, bei dem gleiche Klasse, aber verschiedener Zugriff gilt.

### Zu Aufgabe 4

1. Tabelle: Stufe, Ablage, E-Mail, Verschlüsselung.
2. Je Stufe ein Beispieldokument.
3. Prüfe, ob die Regeln im Alltag befolgbar sind.

### Zu Aufgabe 5

1. Beginn ist das Ende des Kalenderjahres.
2. Addiere die Frist aus der Aufgabe.
3. Schreibe das letzte Aufbewahrungsdatum für beide Fälle.

### Zu Aufgabe 6

1. Scanner aus 13.2 übernehmen.
2. Muster `ghp_` plus mindestens 30 Zeichen ergänzen.
3. Testdatei mit **erfundenem** Wert, dazu ein zu kurzer.
4. Nie echte Token verwenden.

### Zu Aufgabe 7

1. CSV mit erfundenen Personen.
2. Datum lesen, mit heute vergleichen.
3. Nur ausgetretene mit Rolle melden.
4. Leeres Austrittsdatum behandeln.

### Zu Aufgabe 8

1. Sofort: Zugriff sperren, Zugangsdaten ersetzen.
2. Bewerten: wer konnte lesen, was zeigen Protokolle?
3. Einbinden: Informationssicherheit, Datenschutz, Systemverantwortliche.
4. Ursachen beheben und dokumentieren.

### Zusatzfall

Ein Screenshot für eine Anleitung zeigt Namen und E-Mail-Adressen. Wie gehst du vor?

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Was tun mit einem veröffentlichten Passwort?
2. Was ist Need-to-know?
3. Bis wann bei 8 Jahren ab Ende 2026?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Ändern oder widerrufen, dann Fundstellen bereinigen.
2. Zugriff nur, wenn die Aufgabe ihn verlangt.
3. Bis Ende 2034.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
