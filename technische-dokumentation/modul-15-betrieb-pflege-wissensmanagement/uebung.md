# Übung zu Modul 15 - Betrieb, Pflege und Wissensmanagement

| | |
|---|---|
| **Kurs** | Technische Dokumentation (K05) |
| **Priorität** | 2 |
| **Dauer laut Skript** | 16 h (ganzes Modul einschließlich Lesen) |

> **Prüfstand:** Erstellt am 04.12.2026. Die Aufgabentexte sind unverändert aus [`skript.md`](skript.md) übernommen. Hintergrund, Schritte, Kontrollfragen und Zusatzfall sind neu und **nicht erprobt**; die Programmieraufgaben wurden mit diesen Schritten **nicht ausgeführt**.

## Lernziele

Nach dieser Übung kannst du

- Pflege organisieren
- Suche und Nutzung auswerten
- Wissen weitergeben

## Voraussetzungen

- Das Kapitel [`skript.md`](skript.md) dieses Moduls gelesen
- Für Programmieraufgaben: Python 3 und ein Arbeitsordner außerhalb des Repositories, siehe [`../werkzeuge-einrichten.md`](../werkzeuge-einrichten.md)

## Hintergrund

Pflege ist **korrigierend** (Fehler), **vorbeugend** (bevor es bricht) oder **anpassend** (Umfeld ändert sich). **Bus-Faktor:** wie viele Personen ausfallen müssen, bis Wissen fehlt. **Mittlerer reziproker Rang** bewertet, wie weit oben der erste richtige Treffer steht.

## Aufgaben

**Aufgabe 1.** *(leicht)* Unterscheiden Sie korrigierende, vorbeugende und anpassende Pflege und nennen Sie je ein Beispiel aus einer Betriebsdokumentation.

**Aufgabe 2.** *(leicht)* Was bedeutet Bus-Faktor, und warum ist ein Bus-Faktor von eins für Dokumentation ein Risiko?

**Aufgabe 3.** *(leicht bis mittel)* Erklären Sie den Unterschied zwischen Top-3-Quote und mittlerem reziproken Rang. Welche Aussage liefert der eine, die der andere nicht?

**Aufgabe 4.** *(mittel)* Entwerfen Sie für die Rolle „Support-Mitarbeiter“ einen Onboarding-Lernpfad mit fünf Phasen (vor dem ersten Tag, erste Woche, Tag 30, 60, 90) und je zwei bis drei Dokumenten.

**Aufgabe 5.** *(mittel)* Sie finden im Suchprotokoll, dass „Urlaub“ 40-mal ohne Treffer gesucht wurde, obwohl es die Seite „Abwesenheiten melden“ gibt. Welche Maßnahmen schlagen Sie vor?

**Aufgabe 6.** *(mittel, praktisch)* Erweitern Sie das Owner-Skript so, dass es für jeden Owner meldet, wie viele aktive Dokumente er hat, und eine Warnung ausgibt, wenn es mehr als drei sind.

**Aufgabe 7.** *(anspruchsvoll, praktisch)* Erweitern Sie das FAQ-Skript so, dass es zusätzlich Zweiwortkombinationen (zum Beispiel „vpn verbindet“) zählt, und prüfen Sie, ob damit Themen genauer erkennbar werden.

**Aufgabe 8.** *(anspruchsvoll, Transfer)* Ihre Wissensbasis hat folgende Kennzahlen: Owner-Quote 80 Prozent, Aktualitätsquote 40 Prozent, Top-3-Quote 50 Prozent, Antwortzeit auf Rückmeldungen 12 Tage. Entwerfen Sie einen Verbesserungsplan über zwei Quartale und begründen Sie die Reihenfolge.

## Schritt für Schritt

Die Nummern in „Lies 1.2“ oder „aus 3.12“ meinen die Lerneinheiten in `skript.md`.

### Zu Aufgabe 1

1. Drei Definitionen mit je einem Betriebsbeispiel.

### Zu Aufgabe 2

1. Definiere den Begriff.
2. Suche in einem Team die Aufgabe mit Faktor eins.
3. Maßnahme nennen.

### Zu Aufgabe 3

1. Rechne beide an drei erfundenen Suchanfragen.
2. Beschreibe, was nur der Rang zeigt.

### Zu Aufgabe 4

1. Fünf Phasen als Zeilen.
2. Je zwei bis drei Dokumente mit Zweck.
3. Je Phase eine Aufgabe, die Verstehen zeigt.

### Zu Aufgabe 5

1. Wörter der Suchenden mit dem Seitentitel vergleichen.
2. Titel, Stichwort oder Weiterleitung ergänzen.
3. Nach einigen Wochen erneut messen.

### Zu Aufgabe 6

1. Owner-Skript aus 15.2 übernehmen.
2. Aktive Dokumente je Owner zählen.
3. Ab mehr als drei warnen.
4. Grenzfall testen.

### Zu Aufgabe 7

1. FAQ-Skript aus 15.12 übernehmen.
2. Wortpaare aus benachbarten Wörtern bilden.
3. Häufigste ausgeben und mit Einzelwörtern vergleichen.

### Zu Aufgabe 8

1. Kennzahlen gegen Ziele stellen.
2. Ursachenkette bilden.
3. Reihenfolge begründen, zwei Quartale mit Verantwortlichen.

### Zusatzfall

Rückmeldungen bleiben zwölf Tage liegen. Entwirf eine Zuständigkeit mit Antwortziel.

## Hinweise

- Löse jede Aufgabe zuerst selbst und öffne erst dann die Lösungen.
- Alle Namen, Systeme und Zahlen in deinen Antworten sind erfunden; keine echten Zugangsdaten oder personenbezogenen Daten.

## Kontrollfragen

1. Was bedeutet Bus-Faktor eins?
2. Was misst die Top-3-Quote?
3. Welche Pflege reagiert auf eine neue Version?

## Musterlösung

<details>
<summary>Lösungen (erst nach dem Versuch öffnen)</summary>

Die Lösungen zu den acht Aufgaben stehen in [`skript.md`](skript.md) im Abschnitt „Lösungen und Erläuterungen“.

**Kontrollfragen:**

1. Ein Ausfall genügt, und das Wissen fehlt.
2. Anteil der Anfragen mit richtigem Treffer unter den ersten drei.
3. Anpassende.

</details>

## Erweiterungen

- Wende das Ergebnis aus Aufgabe 8 auf einen zweiten erfundenen Fall an.
- Lass eine andere Person eine deiner Anleitungen befolgen und notiere jede Rückfrage.

## Quellen

- [`skript.md`](skript.md) dieses Moduls und [`../docs/skript-quellenverzeichnis.md`](../docs/skript-quellenverzeichnis.md)
