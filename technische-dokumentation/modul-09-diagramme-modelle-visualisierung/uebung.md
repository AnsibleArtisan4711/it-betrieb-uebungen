# Übung zu Modul 09 - Diagramme, Modelle und Visualisierung

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 1 |
| **Dauer laut Skript** | 8 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- das passende Diagramm wählen
- Netzpläne rechnen und prüfen
- Diagramme als Text versionieren

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

Ein Diagramm beantwortet **eine** Frage auf **einer** Ebene. C4: Kontext, Container, Komponente, Code. Im Datenflussdiagramm braucht jeder Prozess Eingang und Ausgang. Eine **Legende** erklärt Formen, Linien und Farben.

## Aufgaben

**Aufgabe 1.** *(leicht)* Erklären Sie, warum ein Architekturdiagramm nur eine Abstraktionsebene zeigen sollte. Nennen Sie die vier Ebenen des C4-Modells.

**Aufgabe 2.** *(leicht)* Welche Regeln gelten für Datenflüsse in einem DFD? Was bedeuten die Begriffe „Wunder“ und „schwarzes Loch“?

**Aufgabe 3.** *(leicht bis mittel)* Warum darf Farbe nicht das einzige Unterscheidungsmerkmal in einem Diagramm sein? Nennen Sie zwei Alternativen.

**Aufgabe 4.** *(mittel)* Zeichnen Sie (als Mermaid-Text) ein Sequenzdiagramm für das Anlegen eines Tickets durch einen Client über eine API in eine Datenbank, mit Fehlerfall bei fehlendem Titel.

**Aufgabe 5.** *(mittel)* Berechnen Sie für das Subnetz `192.168.10.0/26` die Zahl der nutzbaren Geräteadressen und den ersten und letzten nutzbaren Host.

**Aufgabe 6.** *(mittel, praktisch)* Erweitern Sie das Netzwerkskript so, dass es zusätzlich Subnetze meldet, die zu mehr als 80 Prozent belegt sind.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Schreiben Sie ein Skript, das aus der DFD-Datei dieses Moduls ein Mermaid-Flussdiagramm erzeugt (Akteure als Stadion, Prozesse als Rechteck, Speicher als Zylinder, Kanten mit Beschriftung).

**Aufgabe 8.** *(anspruchsvoll, Transfer)* In einem Team kursieren fünf Versionen derselben Architekturgrafik als Bilddateien, keiner weiß, welche stimmt. Entwerfen Sie ein Verfahren, das dieses Problem dauerhaft löst (Format, Ablage, Pflege, Prüfung).

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Zeige, was passiert, wenn Ebenen gemischt werden.
2. Nenne die vier Ebenen und je eine Leserfrage.

### Zu Aufgabe 2

1. Regeln aus 9.3 notieren.
2. Zeichne je ein Beispiel für „Wunder“ und „schwarzes Loch“.
3. Korrigiere es.

### Zu Aufgabe 3

1. Stelle dir den Ausdruck in Graustufen vor.
2. Nenne zwei zusätzliche Merkmale.
3. Wende sie auf eine Skizze an.

### Zu Aufgabe 4

1. Teilnehmer Client, API, Datenbank festlegen.
2. Erfolgsfall schreiben, dann Alternative für fehlenden Titel.
3. In einem Mermaid-fähigen Editor ansehen.

### Zu Aufgabe 5

1. Host-Bits = 32 minus 26.
2. Adressen = 2 hoch Host-Bits, minus Netz und Broadcast.
3. Erste und letzte nutzbare Adresse notieren.
4. Mit `ipcalc` oder Python `ipaddress` kontrollieren.

### Zu Aufgabe 6

1. Netzwerkskript aus 9.2 übernehmen.
2. Auslastung = belegt ÷ nutzbar.
3. Über 80 Prozent melden.
4. Grenzfälle genau 80 und 81 Prozent testen.

### Zu Aufgabe 7

1. DFD-Datei aus 9.3 speichern.
2. Je Elementart die Mermaid-Form ausgeben.
3. Kanten mit Beschriftung.
4. Ergebnis im Editor rendern.

### Zu Aufgabe 8

1. Ein maßgebliches Textformat wählen.
2. Ablage im Repository.
3. Änderung nur mit Review.
4. Bilder automatisch erzeugen, alte Kopien kennzeichnen oder archivieren.

### Zusatzfall

Ein Netzplan soll an eine externe Firma gehen. Was entfernst oder verallgemeinerst du vorher?

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Wie viele nutzbare Adressen hat ein /26?
2. Was ist im DFD ein „schwarzes Loch“?
3. Warum Diagramme als Text?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. 62.
2. Ein Prozess mit Eingang ohne Ausgang.
3. Änderungen sind vergleichbar und überprüfbar.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
