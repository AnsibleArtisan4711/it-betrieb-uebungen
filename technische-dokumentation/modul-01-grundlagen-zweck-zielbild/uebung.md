# Übung zu Modul 01 - Grundlagen, Zweck und Zielbild technischer Dokumentation

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 13 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- die vier Funktionen und vier Diátaxis-Typen unterscheiden
- eine Zielgruppe beschreiben und daraus Regeln ableiten
- Metadaten prüfen und Mängel an einem Text benennen

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

Dokumentation hat einen Zweck und eine Zielgruppe; ohne beides lässt sich Qualität nicht beurteilen. Diátaxis trennt **Tutorial** (lernen), **How-to** (etwas erledigen), **Referenz** (nachschlagen) und **Erklärung** (verstehen). **Single Source of Truth** heißt: jede Angabe wird an einer Stelle gepflegt.

## Aufgaben

**Aufgabe 1.** *(leicht)* Ordnen Sie jede Aussage einer der vier Funktionen von Dokumentation zu (Betrieb, Wartung, Schulung, Nachweis): (a) Eine neue Kollegin richtet allein ihren Arbeitsplatz ein. (b) Ein Auditor verlangt den Beleg, dass Änderungen freigegeben wurden. (c) Ein Entwickler fragt, warum ein Schutzmechanismus so gebaut wurde. (d) Nachts fällt ein Dienst aus, und der Bereitschaftsdienst sucht den Neustart-Befehl.

**Aufgabe 2.** *(leicht)* Erklären Sie in zwei bis drei Sätzen das Prinzip der Single Source of Truth und nennen Sie ein Beispiel aus dem IT-Alltag, bei dem es verletzt wird.

**Aufgabe 3.** *(leicht bis mittel)* Ordnen Sie die folgenden Dokumenttitel den vier Diátaxis-Typen zu und begründen Sie kurz: (a) „Warum wir Container statt virtueller Maschinen nutzen“, (b) „API-Parameter der Schnittstelle Bestellungen“, (c) „Zertifikat erneuern“, (d) „Ihr erstes Deployment in 30 Minuten“.

**Aufgabe 4.** *(mittel)* Erstellen Sie eine Persona (im YAML-Format aus dem Abschnitt Zielgruppenanalyse) für einen neu eingestellten Softwareentwickler, der ein bestehendes System übernimmt. Formulieren Sie zwei konkrete Gestaltungsregeln, die sich aus dem Feld `braucht` ergeben.

**Aufgabe 5.** *(mittel, praktisch)* Schreiben Sie ein Python-Skript, das den Metadatenblock eines Markdown-Dokuments einliest und prüft, ob das Feld `status` einen der erlaubten Werte (`entwurf`, `in_pruefung`, `freigegeben`, `archiviert`) hat. Das Skript soll bei einem ungültigen oder fehlenden Status den Rückgabewert 1 liefern.

**Aufgabe 6.** *(mittel)* Bewerten Sie den folgenden Absatz anhand der sechs Qualitätskriterien und nennen Sie mindestens drei Mängel: „Der Server wird bei Bedarf neu gestartet. Dazu die bekannten Schritte durchführen. Bei Problemen den Admin fragen. (zuletzt bearbeitet: irgendwann 2023)“

**Aufgabe 7.** *(anspruchsvoll)* Erstellen Sie für ein fiktives Unternehmen eine Anforderungszuordnung mit mindestens drei Einträgen (eine gesetzliche Quelle, eine Norm, eine vertragliche Vorgabe) im YAML-Format aus dem Abschnitt Rechtliche Grundlagen. Begründen Sie die gewählten Prüffristen.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Ein Team mit sechs Personen betreibt einen Online-Shop. Die Runbooks sind veraltet, niemand weiß, welche Version gilt, und neue Kollegen finden nichts. Führen Sie das Troubleshooting-Vorgehen (Symptom, Ursachenfeld, Gegenprobe, Maßnahme) für alle drei Symptome durch und entwerfen Sie eine Governance-Kurzfassung mit höchstens fünf Regeln.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Schreibe die vier Funktionen als Spalten auf.
2. Frage je Aussage: Wer liest das, in welcher Lage?
3. Ordne zu und begründe in einem Satz.

### Zu Aufgabe 2

1. Formuliere die Definition in eigenen Worten.
2. Suche in deinem Alltag eine Angabe, die an zwei Orten steht.
3. Beschreibe, was bei einer Änderung passiert.

### Zu Aufgabe 3

1. Prüfe je Titel: lernen, erledigen, nachschlagen oder verstehen?
2. Notiere den Typ und das entscheidende Wort im Titel.
3. Formuliere einen unklaren Titel um.

### Zu Aufgabe 4

1. Suche in Lerneinheit 1.2 das YAML-Format.
2. Lege eine Datei `persona.yml` außerhalb des Repositories an.
3. Fülle alle Felder, zuletzt `braucht`.
4. Leite aus jedem Eintrag in `braucht` eine überprüfbare Regel ab.

### Zu Aufgabe 5

1. Nimm das Skript zum Metadatenblock aus Lerneinheit 1.12 als Vorlage.
2. Lege eine Testdatei mit gültigem, eine mit falschem und eine ohne `status` an.
3. Programmiere die Prüfung und den Rückgabewert.
4. Prüfe nach jedem Lauf mit `echo $?`.

### Zu Aufgabe 6

1. Liste die sechs Kriterien aus Lerneinheit 1.5 auf.
2. Markiere im Absatz jede unbestimmte Angabe.
3. Ordne jedem Mangel ein Kriterium zu.
4. Schreibe den Absatz neu.

### Zu Aufgabe 7

1. Erfinde Unternehmen und Branche.
2. Wähle je eine gesetzliche, normative und vertragliche Quelle; markiere Angaben, die du nicht geprüft hast.
3. Trage sie im Format aus 1.6 ein.
4. Begründe jedes Intervall mit Änderungshäufigkeit und Risiko.

### Zu Aufgabe 8

1. Lege eine Tabelle Symptom, Ursachenfeld, Gegenprobe, Maßnahme an.
2. Fülle eine Zeile je Symptom.
3. Formuliere höchstens fünf Regeln, jede mit Verantwortlichem.
4. Streiche Regeln, die niemand prüfen kann.

### Zusatzfall

Eine Seite „Server“ enthält Anleitung, Begründungen und Parameterliste durcheinander. Teile sie auf und gib jeder neuen Seite Typ, Titel und Zielgruppe.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Wofür steht Single Source of Truth?
2. Welcher Diátaxis-Typ führt Lernende zu einem ersten Erfolg?
3. Was braucht ein Dokument, damit man seine Aktualität beurteilen kann?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Jede Angabe wird an genau einer Stelle gepflegt.
2. Tutorial.
3. Zum Beispiel Stand, Status und verantwortliche Person.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
