# Übung zu Modul 11 - Tools, Formate und Publishing-Prozesse

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 2 |
| **Dauer laut Skript** | 8,75 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Struktur und Aussehen trennen
- Formate begründet wählen
- aus einer Quelle publizieren

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

**Single Source:** eine Quelle, mehrere Ausgaben. Markdown und LaTeX beschreiben Struktur im Text, Word verbindet Bearbeiten und Aussehen. **Docs-as-Code:** Texte wie Code versionieren, prüfen und bauen.

## Aufgaben

**Aufgabe 1.** *(leicht)* Erklären Sie in eigenen Worten den Unterschied zwischen Struktur und Aussehen und ordnen Sie Markdown, LaTeX und Word danach ein.

**Aufgabe 2.** *(leicht)* Was bedeutet „Single Source“, und welches Risiko entsteht, wenn ein erzeugtes PDF von Hand nachbearbeitet wird?

**Aufgabe 3.** *(leicht bis mittel)* Nennen Sie je zwei Vor- und Nachteile von Wiki, Word und Docs-as-Code für eine Betriebsdokumentation.

**Aufgabe 4.** *(mittel)* Schreiben Sie eine Markdown-Seite (Überschrift, Aufzählung, nummerierte Liste, Tabelle, Verweis, Front Matter mit Titel und Owner) für eine Anleitung Ihrer Wahl und wandeln Sie sie mit Pandoc in HTML um.

**Aufgabe 5.** *(mittel)* Entscheiden Sie für drei Dokumente (Notfallplan für die Geschäftsleitung, Entwicklerhandbuch, FAQ für Support-Mitarbeiter) jeweils Format und Werkzeug und begründen Sie die Wahl.

**Aufgabe 6.** *(mittel, praktisch)* Erweitern Sie das Wiki-Prüfskript um eine Regel, die Seiten ohne Owner meldet (Feld `owner` im Kopf fehlt oder ist leer).

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das Static-Site-Skript so, dass es bei fehlendem Owner mit einer Fehlermeldung abbricht und einen von Null verschiedenen Rückgabewert liefert, und erzeugen Sie zusätzlich eine Seite `index.html` mit einer Liste aller Seiten.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Ihre Organisation hat 300 Word-Dokumente, 80 Wiki-Seiten und ein Repository mit 40 Markdown-Dateien. Entwerfen Sie einen Plan, wie daraus eine Single-Source-Struktur mit HTML- und PDF-Ausgabe werden könnte, und nennen Sie die Risiken.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Erkläre Struktur und Aussehen am Beispiel Überschrift.
2. Ordne die drei Formate ein.

### Zu Aufgabe 2

1. Beschreibe den Weg von Quelle zu PDF.
2. Zeige, was eine Handkorrektur beim nächsten Bau bewirkt.

### Zu Aufgabe 3

1. Tabelle mit je zwei Vor- und Nachteilen.
2. Gewichte für Betriebsdoku (Verfügbarkeit im Störfall).

### Zu Aufgabe 4

1. Datei mit Front Matter anlegen.
2. Alle verlangten Elemente einbauen.
3. Mit Pandoc wandeln (installiert nach Anleitung des Herstellers):

```bash
pandoc anleitung.md -s -o anleitung.html
```

4. Ergebnis im Browser prüfen.

### Zu Aufgabe 5

1. Je Dokument Leser, Nutzungssituation, Änderungshäufigkeit notieren.
2. Format und Werkzeug wählen.
3. Offline-Bedarf beim Notfallplan beachten.

### Zu Aufgabe 6

1. Wiki-Prüfskript aus 11.4 übernehmen.
2. Kopf auslesen, `owner` leer oder fehlend melden.
3. Zwei Testseiten.

### Zu Aufgabe 7

1. Static-Site-Skript aus 11.6 übernehmen.
2. Vor dem Schreiben alle Seiten prüfen, bei Fehler mit Rückgabewert ungleich 0 enden.
3. `index.html` mit Links erzeugen.
4. Rückgabewert mit `echo $?` prüfen.

### Zu Aufgabe 8

1. Bestand zählen und klassifizieren (behalten, überarbeiten, archivieren).
2. Pilotbereich wählen.
3. Konvertierung stichprobenweise prüfen.
4. Risiken mit Gegenmaßnahme.

### Zusatzfall

Eine Tabelle sieht im PDF anders aus als im HTML. Wo suchst du zuerst?

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Was bedeutet Single Source?
2. Welches Werkzeug wandelt zwischen Formaten?
3. Nachteil handbearbeiteter PDFs?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Eine gepflegte Quelle für alle Ausgaben.
2. Zum Beispiel Pandoc.
3. Die Änderung geht beim nächsten Bau verloren.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
