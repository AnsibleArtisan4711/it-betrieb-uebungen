# Übung zu Modul 10 - Versionierung, Review und Qualitaetssicherung

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 16,75 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Git für Dokumente nutzen
- Status- und Freigabemodelle entwerfen
- Qualität messen

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

**Commit** (gesicherter Stand), **Branch** (Entwicklungslinie), **Merge** (Zusammenführen), **Tag** (benannte Marke). Ein geschützter Hauptzweig erzwingt Review. Git allein ist kein revisionssicheres Protokoll: Verlauf kann umgeschrieben werden, und Autorenangaben sind ohne Signatur nicht belegt.

## Aufgaben

**Aufgabe 1.** *(leicht)* Erklären Sie die Begriffe Commit, Branch, Merge und Tag in je einem Satz.

**Aufgabe 2.** *(leicht)* Worin unterscheiden sich Freigabestatus und Dokumentenstatus? Geben Sie ein Beispiel, bei dem beide verschieden sind.

**Aufgabe 3.** *(leicht bis mittel)* Warum sollte der Hauptzweig geschützt sein? Welche zwei Einschränkungen hat Git als Audit Trail?

**Aufgabe 4.** *(mittel)* Entwerfen Sie ein Statusmodell (Zustände, Übergänge, Rollen) für Richtlinien, bei dem ein Rückfall von „freigegeben“ nur über eine neue Version möglich ist.

**Aufgabe 5.** *(mittel)* Erstellen Sie eine Vorlage für Änderungsanträge mit fünf Abschnitten und begründen Sie jeden.

**Aufgabe 6.** *(mittel, praktisch)* Führen Sie im Testverzeichnis den Git-Ablauf aus dem Modul aus und beantworten Sie: Was zeigt `git log --oneline --graph` nach dem Merge mit `--no-ff`? Was würde ohne `--no-ff` anders aussehen?

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das Metrikskript um die Kennzahl „Anteil der Dokumente, die in den letzten 90 Tagen geprüft wurden“ und um eine Ausgabe der drei ältesten Dokumente.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Ein Team arbeitet mit Word-Dateien auf einem Netzlaufwerk. Es gibt häufig Streit um die gültige Fassung. Entwerfen Sie einen Umstieg auf Versionskontrolle mit Review und Freigabe, der auch für Mitarbeitende ohne Git-Kenntnisse praktikabel ist.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Je Begriff ein Satz.
2. Zeichne einen Verlauf mit Zweig und Zusammenführung.

### Zu Aufgabe 2

1. Lies 10.5 und 10.13.
2. Suche ein Beispiel, bei dem beide abweichen.

### Zu Aufgabe 3

1. Nenne, was ohne Schutz passieren kann.
2. Prüfe die zwei Einschränkungen aus 10.15.
3. Nenne eine Gegenmaßnahme.

### Zu Aufgabe 4

1. Zustände als Kreise, Übergänge als Pfeile mit Rolle.
2. Kein Pfeil von „freigegeben“ zurück, nur neue Version.
3. Archivierung ergänzen.

### Zu Aufgabe 5

1. Fünf Abschnitte entwerfen.
2. Je Abschnitt: Welche Frage erspart er dem Review?

### Zu Aufgabe 6

1. Neues Testverzeichnis anlegen, nie in einem echten Repository.
2. Ablauf aus 10.2 ausführen.
3. `git log --oneline --graph` ansehen.
4. In einer zweiten Kopie ohne `--no-ff` wiederholen und vergleichen.

### Zu Aufgabe 7

1. Metrikskript aus 10.7 übernehmen.
2. Datumsgrenze 90 Tage berechnen.
3. Nach Prüfdatum sortieren, drei älteste ausgeben.
4. Leeres Datum behandeln.

### Zu Aufgabe 8

1. Einstieg über eine Weboberfläche planen.
2. Rollen und Freigabeweg festlegen.
3. Pilot mit wenigen Dokumenten.
4. Umgang mit Word-Dateien und Schulung regeln.

### Zusatzfall

Eine freigegebene Richtlinie enthält einen Tippfehler. Beschreibe den Weg nach deinem Statusmodell.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Was ist ein Tag?
2. Warum Vier-Augen-Prinzip?
3. Was bewirkt `--no-ff`?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Eine benannte Marke auf einem Stand.
2. Fehler und unbemerkte Änderungen werden eher erkannt.
3. Ein eigener Merge-Commit bleibt sichtbar.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
