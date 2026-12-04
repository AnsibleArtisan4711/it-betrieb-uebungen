# Übung zu Modul 05 - System-, Betriebs- und Administrationsdokumentation

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 8,75 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- System, Architektur, Konfiguration und Betrieb dokumentieren
- Runbooks schreiben
- Abhängigkeiten auswerten

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

**Systemübersicht** (was, wozu, wer), **ADR** (warum so entschieden), **Konfigurationsdoku** (wie eingestellt), **Betriebshandbuch** (Regelbetrieb), **Runbook** (Handeln im Fall). **Configuration Drift:** Ist und Dokumentation laufen auseinander. Abhängigkeiten sind **hart** (Ausfall) oder **weich** (Einschränkung).

## Aufgaben

**Aufgabe 1.** *(leicht)* Nennen Sie die acht Bestandteile einer Systemübersicht und erklären Sie, warum sie bewusst kurz gehalten wird.

**Aufgabe 2.** *(leicht)* Erklären Sie den Unterschied zwischen einer Konfigurationsreferenz und der Konfigurationsdokumentation einer konkreten Installation. Was ist Configuration Drift?

**Aufgabe 3.** *(leicht bis mittel)* Welche Aussagen gehören in eine ADR und welche in die Bausteinsicht? (a) „Wir nutzen PostgreSQL, weil die Transaktionssicherheit wichtiger ist als die Skalierbarkeit.“ (b) „Die Shop-Anwendung greift über Port 5432 auf die Datenbank zu.“ (c) „Alternativen waren MySQL und eine Dokumentendatenbank.“

**Aufgabe 4.** *(mittel)* Erstellen Sie für ein System Ihrer Wahl eine Datei `system.yml` im Format des Abschnitts Systemübersicht und listen Sie fünf Systeme, die davon abhängen oder von denen es abhängt, mit Typ (hart oder weich).

**Aufgabe 5.** *(mittel)* Entwerfen Sie ein Störungs-Runbook für den Alarm „Webserver antwortet nicht“ mit Voraussetzungen, mindestens fünf Schritten (Diagnose, Behebung), Prüfung, Eskalation und Rückweg.

**Aufgabe 6.** *(mittel, praktisch)* Schreiben Sie ein Skript, das eine Abhängigkeitsdatei im Format des Abschnitts Abhängigkeiten einliest und alle Systeme ausgibt, von denen *kein anderes* System abhängt (Endpunkte der Kette).

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das Abhängigkeits-Skript um eine Zykluserkennung und testen Sie es mit einer Datei, in der `a` von `b` und `b` von `a` abhängt.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Bei einem Ausfall der Datenbank war das Runbook veraltet, die CMDB nannte einen Owner, der die Firma verlassen hat, und das Wiki war nicht erreichbar. Analysieren Sie die drei Ursachenfelder und entwerfen Sie je eine Maßnahme mit Verantwortlichem, Frist und Erfolgskriterium.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Lies 5.1, dann decke ab.
2. Schreibe die acht Bestandteile auf.
3. Erkläre, wo Einzelheiten stattdessen stehen.

### Zu Aufgabe 2

1. Formuliere beide Begriffe mit einem Beispiel.
2. Beschreibe, wie Drift entsteht.
3. Nenne eine Methode, sie zu erkennen.

### Zu Aufgabe 3

1. Frage je Aussage: Begründung oder Aufbau?
2. Ordne zu.
3. Erkläre, warum die Alternativen mit in die ADR gehören.

### Zu Aufgabe 4

1. Übernimm das Format aus 5.1.
2. Fülle `system.yml` mit erfundenen Werten.
3. Liste fünf Abhängigkeiten mit Richtung und Typ.
4. Begründe jedes „hart“.

### Zu Aufgabe 5

1. Alarmtext und Voraussetzungen notieren.
2. Erst prüfen, dann ändern.
3. Je Schritt Befehl oder Handlung und erwartetes Ergebnis; nicht Geprüftes markieren.
4. Eskalation mit Zeitgrenze, Rückweg.

### Zu Aufgabe 6

1. Datei im Format aus 5.6 anlegen.
2. Sammle alle Systeme und alle, von denen etwas abhängt.
3. Die Differenz ist das Ergebnis.
4. Mit drei Systemen von Hand prüfen.

### Zu Aufgabe 7

1. Erweitere das Skript um eine Tiefensuche mit „gerade besucht“-Menge.
2. Testdatei mit `a` und `b` im Kreis.
3. Gib den Kreis aus statt endlos zu laufen.
4. Teste auch eine Datei ohne Kreis.

### Zu Aufgabe 8

1. Drei Felder: Runbook, CMDB, Wiki.
2. Je Ursache, Maßnahme, Person, Frist, Kriterium.
3. Prüfe: Was hilft, wenn das Wiki wieder ausfällt?

### Zusatzfall

Eine neue Kollegin hat Rufbereitschaft und kennt das System nicht. Prüfe dein Runbook aus Aufgabe 5 aus ihrer Sicht.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Was hält eine ADR fest?
2. Was ist Configuration Drift?
3. Wo gehört der Neustartbefehl hin?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Eine Entscheidung mit Kontext, Alternativen und Folgen.
2. Abweichung der tatsächlichen von der beschriebenen Konfiguration.
3. Ins Runbook.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
