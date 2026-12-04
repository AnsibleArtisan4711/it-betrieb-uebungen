# Übung zu Modul 04 - Technische Schreibweise und Stilregeln

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 8 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Anweisungen eindeutig formulieren
- Terminologie und Warnhinweise sauber setzen
- Textregeln mit Skripten prüfen

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

Regeln für Anweisungen: eine Handlung je Schritt, aktive Verben, Bedingung **vor** der Handlung, erwartetes Ergebnis nennen. Ein Warnhinweis sagt **Signalwort, Gefahr, Folge, Vermeidung** und steht vor dem gefährlichen Schritt.

## Aufgaben

**Aufgabe 1.** *(leicht)* Nennen Sie sechs Regeln des technischen Schreibstils und erklären Sie, warum Passiv und Nominalstil in Handlungsanweisungen problematisch sind.

**Aufgabe 2.** *(leicht)* Erklären Sie den Unterschied zwischen Begriff, Benennung und Definition am Beispiel „Server“. Was ist hier das Problem der Homonymie?

**Aufgabe 3.** *(leicht bis mittel)* Formulieren Sie die folgenden Sätze als klare Handlungsanweisungen um: (a) „Die Konfiguration ist zu überprüfen und der Dienst gegebenenfalls neu zu starten.“ (b) „Nach Durchführung der Installation erfolgt die Aktivierung der Lizenz.“

**Aufgabe 4.** *(mittel)* Verbessern Sie den folgenden Warnhinweis und ergänzen Sie fehlende Bestandteile: „Achtung! Beim Zurücksetzen alles weg.“ Wählen Sie ein passendes Signalwort und begründen Sie die Wahl.

**Aufgabe 5.** *(mittel)* Schreiben Sie eine Schritt-für-Schritt-Anleitung „Benutzer in der Verwaltung sperren“ mit Zweck, Voraussetzungen, mindestens vier Schritten, Prüfung und Fehlerfall. Die Oberfläche denken Sie sich aus.

**Aufgabe 6.** *(mittel, praktisch)* Schreiben Sie ein Python-Skript, das in einem Text prüft, ob das Wort „Sicherung“ alleinstehend (nicht in „Datensicherung“) vorkommt, und die Zeilen ausgibt.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das Mehrdeutigkeits-Skript um eine Regel, die Zahlen mit den Einheiten „MB“ und „GB“ im selben Dokument meldet (Hinweis auf mögliche Verwechslung), und erklären Sie, warum dies ein Qualitätsrisiko ist.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* In Ihrem Team beschweren sich Betriebsmitarbeitende, dass Runbooks „nicht stimmen“. Ihre Auswertung der Review-Kommentare zeigt 40 Prozent „Handlung“, 30 Prozent „Terminologie“, 20 Prozent „Eindeutigkeit“, 10 Prozent „Stil“. Entwerfen Sie einen Maßnahmenplan mit drei Schritten und Erfolgskriterien.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Sammle sechs Regeln aus 4.1.
2. Suche für Passiv und Nominalstil je ein eigenes Beispiel.
3. Erkläre, was dabei unklar bleibt (wer, was, wann).

### Zu Aufgabe 2

1. Definiere Begriff, Benennung, Definition.
2. Nenne zwei Bedeutungen von „Server“.
3. Lege fest, wie du sie im Text unterscheidest.

### Zu Aufgabe 3

1. Zerlege jeden Satz in einzelne Handlungen.
2. Ziehe Bedingungen nach vorne.
3. Ersetze „gegebenenfalls“ durch eine prüfbare Bedingung.

### Zu Aufgabe 4

1. Suche die Bestandteile in 4.5.
2. Frage: Was genau geht verloren, kann man es zurückholen, was tun vorher?
3. Wähle das Signalwort nach der Schwere und begründe.

### Zu Aufgabe 5

1. Erfinde die Oberfläche und schreibe sie knapp auf.
2. Zweck und Voraussetzungen zuerst.
3. Je Schritt eine Handlung mit sichtbarem Ergebnis.
4. Prüfung und Fehlerfall ergänzen.
5. Lass jemanden die Anleitung ohne Hilfe befolgen.

### Zu Aufgabe 6

1. Lege einen Testtext mit „Sicherung“ und „Datensicherung“ an.
2. Nutze Wortgrenzen im regulären Ausdruck.
3. Gib Zeilennummer und Zeile aus.
4. Teste auch „Sicherungen“ und entscheide bewusst.

### Zu Aufgabe 7

1. Übernimm das Mehrdeutigkeits-Skript aus 4.7.
2. Erkenne Zahl mit Einheit MB und GB.
3. Melde nur, wenn beides im selben Dokument vorkommt.
4. Begründe das Risiko mit einem Beispiel.

### Zu Aufgabe 8

1. Ordne die Maßnahmen nach den Anteilen.
2. Drei Schritte mit Person und Termin.
3. Je Schritt ein messbares Erfolgskriterium.

### Zusatzfall

„Das System sollte bei Gelegenheit aktualisiert werden.“ Mache daraus eine prüfbare Anweisung.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Wo steht ein Warnhinweis?
2. Was ist ein Homonym?
3. Wie viele Handlungen je Schritt?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Vor dem Schritt, bei dem die Gefahr entsteht.
2. Ein Wort mit mehreren Bedeutungen.
3. Möglichst eine.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
