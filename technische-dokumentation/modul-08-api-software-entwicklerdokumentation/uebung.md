# Übung zu Modul 08 - API-, Software- und Entwicklerdokumentation

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 8,75 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- API-Dokumentation aufbauen
- Versionen und Changelogs führen
- Docstrings prüfen

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

**Referenz** beschreibt vollständig, **Anleitung** führt zu einem Ziel, **Beispiel** zeigt es lauffähig. **OpenAPI** beschreibt HTTP-Schnittstellen maschinenlesbar. Semantische Versionierung: **MAJOR** inkompatibel, **MINOR** neue kompatible Funktion, **PATCH** Fehlerbehebung.

## Aufgaben

**Aufgabe 1.** *(leicht)* Worin unterscheiden sich Referenz, Anleitung und Beispiel in der API-Dokumentation? Wozu dient jeder Teil?

**Aufgabe 2.** *(leicht)* Warum soll ein Code-Kommentar das „Warum“ und nicht das „Was“ erklären? Geben Sie ein Beispiel für einen schlechten und einen guten Kommentar.

**Aufgabe 3.** *(leicht bis mittel)* Welche Versionsnummer folgt auf 2.4.1 bei (a) einer Fehlerbehebung, (b) einer neuen, kompatiblen Funktion, (c) einer inkompatiblen Änderung?

**Aufgabe 4.** *(mittel)* Schreiben Sie ein OpenAPI-Dokument für eine Operation POST auf `/tickets`, die ein Ticket mit Titel anlegt und bei Erfolg 201, bei fehlendem Titel 400 liefert.

**Aufgabe 5.** *(mittel)* Entwerfen Sie die Gliederung einer README für ein internes Kommandozeilenwerkzeug und begründen Sie die Reihenfolge.

**Aufgabe 6.** *(mittel, praktisch)* Schreiben Sie ein Skript, das ein Changelog im Keep-a-Changelog-Format einliest und prüft, ob die Versionen absteigend geordnet sind und jede ein Datum im Format JJJJ-MM-TT hat.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das Docstring-Skript so, dass es zusätzlich Funktionen meldet, deren Docstring nicht jeden Parameter der Funktion erwähnt.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Ein Team pflegt die API-Dokumentation in einem Wiki, die Entwickler ändern die API ohne Rücksprache. Nutzer beschweren sich über falsche Angaben. Analysieren Sie die Ursachen und entwerfen Sie einen Ablauf, der die Dokumentation zuverlässig aktuell hält.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Je Teil einen Satz: Frage, die er beantwortet.
2. Zeige alle drei an einer Operation.

### Zu Aufgabe 2

1. Suche einen eigenen Kommentar.
2. Schreibe die schlechte und die gute Fassung.
3. Erkläre, welche Information nur der Kommentar liefert.

### Zu Aufgabe 3

1. Wende die drei Regeln aus dem Hintergrund auf 2.4.1 an.
2. Beachte, welche Stellen auf null gesetzt werden.

### Zu Aufgabe 4

1. Grundgerüst aus 8.2 übernehmen.
2. Pfad `/tickets`, Methode `post`, Pflichtfeld Titel.
3. Antworten 201 und 400 beschreiben.
4. Mit einem OpenAPI-Prüfer oder Editor kontrollieren; ohne Prüfer als ungeprüft kennzeichnen.

### Zu Aufgabe 5

1. Gliederung nach den Fragen eines neuen Nutzers ordnen.
2. Schnellstart weit oben.
3. Reihenfolge begründen.

### Zu Aufgabe 6

1. Beispiel aus 8.7 als Testdatei.
2. Versionszeilen mit regulärem Ausdruck lesen.
3. Reihenfolge als Zahlentupel vergleichen, Datum prüfen; `Unreleased` ausnehmen.
4. Mit vertauschten Versionen testen.

### Zu Aufgabe 7

1. Übernimm das Docstring-Skript aus 8.3.
2. Parameternamen mit `ast` auslesen.
3. Namen im Docstring suchen.
4. Funktion mit und ohne vollständigen Text testen.

### Zu Aufgabe 8

1. Heutigen Weg einer Änderung zeichnen.
2. Beschreibung neben den Code legen.
3. Prüfschritt in Review oder Pipeline.
4. Verantwortung und Veröffentlichung festlegen.

### Zusatzfall

Ein Feld wird umbenannt. Formuliere den Changelog-Eintrag und einen Migrationshinweis.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Welche Stelle ändert sich bei einer inkompatiblen Änderung?
2. Was erklärt ein guter Kommentar?
3. Was gehört in Release Notes?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. MAJOR.
2. Das Warum.
3. Für Nutzer relevante Änderungen.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
