# Übung zu Modul 02 - Dokumentationsstrategie und Zielbild

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 8,75 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- eine Dokumentationsstrategie in ihre Bestandteile zerlegen
- Informationsbedarf erheben
- Betriebsmodelle begründet vergleichen

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

Eine Strategie beantwortet, **für wen**, **wozu**, **was** (und was nicht), **wer** pflegt und **woran man Erfolg erkennt**. Betriebsmodelle: zentral (einheitlich, Engpass), dezentral (nah am Wissen, uneinheitlich), hybrid (gemeinsame Regeln, Pflege in den Teams).

## Aufgaben

**Aufgabe 1.** *(leicht)* Nennen Sie die sechs Bestandteile einer Dokumentationsstrategie und erklären Sie in je einem Satz, welche Frage sie beantworten.

**Aufgabe 2.** *(leicht)* Ein Kollege sagt: „Unser Zweck ist, dass das Dokument alle Informationen zur Datenbank enthält.“ Warum ist das kein guter Zweck? Formulieren Sie ihn mit dem Zweckstempel neu.

**Aufgabe 3.** *(leicht bis mittel)* Ordnen Sie die Quellen Interview, Beobachtung, Supportticket-Analyse, Nutzungsdaten und Umfrage jeweils einer Stärke und einer Schwäche zu.

**Aufgabe 4.** *(mittel)* Erstellen Sie eine Informationsbedarfsmatrix (mindestens sechs Zeilen) für ein Team aus Betrieb, Entwicklung und Datenschutz und markieren Sie die Lücken.

**Aufgabe 5.** *(mittel, praktisch)* Erweitern Sie das Skript zur Dokumentationsstufe so, dass es zusätzlich eine vierte Bewertung (Schutzbedarf, 1 bis 3) mit doppeltem Gewicht berücksichtigt, und geben Sie die Stufen für drei selbst gewählte Systeme aus.

**Aufgabe 6.** *(mittel)* Vergleichen Sie zentrales, dezentrales und hybrides Betriebsmodell für ein Unternehmen mit 300 Beschäftigten und 12 Entwicklungsteams. Empfehlen Sie eines und begründen Sie die Empfehlung.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Schreiben Sie ein Skript, das aus der Bestandsdatei des Abschnitts Erfolgskriterien die Aktualitätsquote (Anteil geprüfter, nicht überfälliger Dokumente an allen Dokumenten mit Runbook) berechnet und als Prozentzahl ausgibt.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Ihre Auswertung zeigt: 60 Prozent der Dokumente haben keinen Owner, 40 Prozent sind überfällig und die Nutzung ist niedrig. Ermitteln Sie die wahrscheinlichste Ursachenkette und entwerfen Sie einen Maßnahmenplan mit Reihenfolge, Verantwortlichen und Erfolgskriterien.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Lies 2.1 und decke den Text ab.
2. Schreibe die sechs Bestandteile auf.
3. Formuliere je eine Frage und vergleiche.

### Zu Aufgabe 2

1. Suche in 2.3 den Zweckstempel.
2. Benenne, was am Satz des Kollegen fehlt (Leser, Handlung, Ergebnis).
3. Schreibe den Zweck neu und prüfe, ob man sein Erreichen beobachten kann.

### Zu Aufgabe 3

1. Tabelle Quelle, Stärke, Schwäche.
2. Überlege je Quelle: Zeigt sie, was Menschen sagen oder was sie tun?
3. Notiere, welche zwei Quellen sich ergänzen.

### Zu Aufgabe 4

1. Spalten: Zielgruppe, Frage, benötigtes Dokument, vorhanden, aktuell.
2. Mindestens zwei Zeilen je Gruppe.
3. Markiere Lücken und ordne sie nach Folgen.

### Zu Aufgabe 5

1. Übernimm das Skript zur Dokumentationsstufe aus 2.4 in eine eigene Datei.
2. Lauf es unverändert.
3. Ergänze Schutzbedarf mit Gewicht 2 und passe die Schwellen begründet an.
4. Teste drei Systeme, darunter die Extremwerte.

### Zu Aufgabe 6

1. Kriterien festlegen: Einheitlichkeit, Aufwand, Nähe zum Wissen, Engpassrisiko.
2. Bewerte alle drei Modelle in einer Tabelle.
3. Empfehle eines und nenne, was dagegen spricht.

### Zu Aufgabe 7

1. Suche in 2.7 die Bestandsdatei und speichere sie als `bestand.csv`.
2. Lege fest, was als geprüft und was als überfällig gilt.
3. Zähle nur Dokumente mit Runbook, wie verlangt.
4. Rechne das Ergebnis einmal von Hand nach und fange den Fall „keine Dokumente“ ab.

### Zu Aufgabe 8

1. Zeichne: Was führt wozu (Owner fehlt, Prüfung fehlt, Vertrauen sinkt)?
2. Wähle die wahrscheinlichste Wurzel und nenne die Gegenprobe.
3. Maßnahmenplan mit Reihenfolge, Person, Termin, Kennzahl.

### Zusatzfall

Die Leitung will „alles dokumentiert“ haben. Schreibe eine halbe Seite Scope mit drei Dingen, die bewusst nicht dokumentiert werden.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Was gehört neben dem Inhalt in den Scope?
2. Nachteil eines rein zentralen Modells?
3. Warum reicht eine Umfrage allein nicht?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Was ausdrücklich nicht dokumentiert wird.
2. Engpass und Abstand zum Fachwissen.
3. Sie zeigt Meinungen, nicht das tatsächliche Verhalten.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
