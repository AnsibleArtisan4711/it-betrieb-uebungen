# Übung zu Modul 06 - Prozess-, Arbeits- und Verfahrensdokumentation

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 14,5 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Prozesse, SOPs und Arbeitsanweisungen abgrenzen
- Rollen mit RACI festlegen
- Freigabe und Vertretung regeln

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

Dokumentenpyramide: **Richtlinie** (was gilt), **SOP** (wie läuft der Vorgang), **Arbeitsanweisung** (wie genau), **Checkliste** (nichts vergessen). RACI: genau ein **A** je Aufgabe. Ein Prozess braucht Auslöser, Eingaben, Schritte, Ergebnis, Rollen, Kennzahl.

## Aufgaben

**Aufgabe 1.** *(leicht)* Nennen Sie die sieben Fragen, die eine vollständige Prozessbeschreibung beantwortet, und erklären Sie, warum ein Prozess ohne Trigger nicht funktioniert.

**Aufgabe 2.** *(leicht)* Worin unterscheiden sich Richtlinie, SOP, Arbeitsanweisung und Checkliste? Ordnen Sie sie in einer Dokumentenpyramide.

**Aufgabe 3.** *(leicht bis mittel)* Erklären Sie funktionale und hierarchische Eskalation. Welche Art wäre in den folgenden Fällen angemessen? (a) Ein Service-Desk-Mitarbeiter kann ein Netzwerkproblem nicht diagnostizieren. (b) Ein Großkunde droht mit Kündigung, die Frist läuft in zwei Stunden ab.

**Aufgabe 4.** *(mittel)* Erstellen Sie den Prozesssteckbrief (YAML) für den Prozess „Dokument außer Dienst stellen“ mit Trigger, Eingaben, Ergebnis, mindestens vier Schritten, Rollen und Kennzahl.

**Aufgabe 5.** *(mittel)* Erstellen Sie eine RACI-Matrix für den Prozess „Runbook nach Systemänderung aktualisieren“ mit mindestens fünf Aufgaben und vier Rollen und überprüfen Sie sie gegen die Regeln.

**Aufgabe 6.** *(mittel, praktisch)* Schreiben Sie ein Skript, das eine Rollenübersicht (CSV mit `rolle;inhaber;vertretung`) einliest und alle Personen ausgibt, die mehr als drei Rollen innehaben.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das Vertretungsskript so, dass es für einen Zeitraum von Beginn bis Ende (zwei Daten) alle Tage ausgibt, an denen niemand für die Rolle verfügbar ist.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* In einem Team werden Freigaben regelmäßig um Wochen verzögert, weil der einzige Approver oft unterwegs ist. Gleichzeitig freigeben Autoren aus Zeitdruck ihre Dokumente selbst. Analysieren Sie die Ursachen und entwerfen Sie ein Freigabekonzept mit Freigabematrix, Vertretungsregel und Eskalation.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Notiere die sieben Fragen aus 6.1.
2. Beschreibe einen Prozess ohne Auslöser.
3. Erkläre, was dann niemand tut.

### Zu Aufgabe 2

1. Zeichne die Pyramide.
2. Je Ebene Zweck, Leser, Änderungshäufigkeit.
3. Ein Beispiel je Ebene.

### Zu Aufgabe 3

1. Frage je Fall: Fehlt Wissen oder eine Entscheidung?
2. Ordne zu.
3. Notiere, was bei der Eskalation übergeben wird.

### Zu Aufgabe 4

1. Format aus 6.1 übernehmen.
2. Auslöser als beobachtbares Ereignis.
3. Mindestens vier Schritte mit Rolle.
4. Kennzahl mit Messweg.

### Zu Aufgabe 5

1. Fünf Aufgaben als Zeilen, vier Rollen als Spalten.
2. Zuerst A, dann R, dann C und I.
3. Regeln aus 6.13 zeilen- und spaltenweise prüfen.

### Zu Aufgabe 6

1. CSV `rolle;inhaber;vertretung` mit erfundenen Namen anlegen.
2. Mit `csv` und Trennzeichen `;` lesen.
3. Rollen je Person zählen, über drei ausgeben.
4. Grenzfall genau drei testen.

### Zu Aufgabe 7

1. Übernimm das Vertretungsskript aus 6.14.
2. Zwei Daten als Argumente, Tag für Tag durchlaufen.
3. Nur Tage ausgeben, an denen Inhaber und Vertretung fehlen.
4. Teste einen Zeitraum mit und ohne Lücke.

### Zu Aufgabe 8

1. Zeichne den heutigen Ablauf und markiere Wartestellen.
2. Freigabematrix: Dokumentklasse, Approver, Vertretung, Frist.
3. Regle, dass Autor und Approver verschieden sind.
4. Eskalation bei Fristablauf.

### Zusatzfall

Die einzige Person, die die Datensicherung prüft, ist drei Wochen weg. Schreibe die Vertretungsregel dazu.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Wie viele A je Aufgabe?
2. Funktionale Eskalation holt was?
3. Was steht in einer SOP unter Aufzeichnungen?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Genau eines.
2. Fachwissen.
3. Welche Nachweise entstehen und wo sie liegen.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
