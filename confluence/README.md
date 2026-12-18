# Confluence (N41)

Übungsreihe zu Atlassian Confluence: Grundlagen und Zielbild, Spaces und Seitenstruktur, Seitenbearbeitung und Vorlagen, Dokumentation und Runbooks, Berechtigungen und Datenschutz, Zusammenarbeit und Freigaben, Jira-Integration, Administration und Governance, Suche und Metadaten, Migration und Lifecycle, Automation und APIs sowie Kosten, Skalierung, Resilienz und Troubleshooting. 12 Module, 105 Unterrichtseinheiten zu 45 Minuten, davon 6 Module mit Priorität 2. Keine Prüfungsfragen. Der Kurs wurde aus dem Prompt N41 der Reihe „Lehrplan-Prompts“ ausgearbeitet; einen Excel-Lehrplan gibt es nicht, Module, UE und Prioritäten sind ein Vorschlag der Ausarbeitung.

> **Prüfstand, ehrlich:** **Als Python- und SQLite-Modell im Cloud-Container ausgeführt (Ubuntu 24.04), nicht auf Confluence.** Es lief kein Confluence und kein Jira; die Skripte rechnen mit einem erfundenen Wiki (6 Spaces, 21 Seiten, 8 Konten), CQL steht als Text, Modul 11 nutzt einen lokalen Mock-Server. Aussagen zu Atlassian-Diensten sind Fachwissen und nicht bestätigt; für Teil B wurden drei Atlassian-Seiten als Suchauszug gelesen (Anlegen eines Space, Seitenbeschränkungen, Labels). Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md); Anmerkungen zum Lehrplan: [`lehrplan-korrekturen.md`](lehrplan-korrekturen.md).

## Umgebung

Eine Confluence-Testinstanz für den freiwilligen Teil B wurde **nicht** aufgebaut. Die Skripte arbeiten unter `/tmp/cf41`. Einrichtung: [`werkzeuge-einrichten.md`](werkzeuge-einrichten.md).

## Module

| Nr. | Modul | Zeit | Prüfstand |
|---|---|---|---|
| 01 | [Confluence Grundlagen, Einsatzszenarien und Zielbild](01-grundlagen-und-zielbild/) | 6,75 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 02 | [Spaces, Seitenstruktur und Navigation](02-spaces-seitenstruktur-und-navigation/) | 6,75 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 03 | [Seitenbearbeitung, Templates und Content-Qualität](03-seitenbearbeitung-templates-und-content-qualitaet/) | 6,75 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 04 | [Dokumentation, Runbooks und Wissensmanagement](04-dokumentation-runbooks-und-wissensmanagement/) | 6,75 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 05 | [Berechtigungen, Security und Datenschutz](05-berechtigungen-security-und-datenschutz/) | 7,5 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 06 | [Zusammenarbeit, Reviews und Freigabeprozesse](06-zusammenarbeit-reviews-und-freigabeprozesse/) (Priorität 2) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 07 | [Jira-Integration und Atlassian-Ökosystem](07-jira-integration-und-atlassian-oekosystem/) (Priorität 2) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 08 | [Administration, Governance und Betriebsmodell](08-administration-governance-und-betriebsmodell/) (Priorität 2) | 6,75 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 09 | [Suchen, Metadaten und Auffindbarkeit](09-suchen-metadaten-und-auffindbarkeit/) (Priorität 2) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 10 | [Migration, Import und Content-Lifecycle](10-migration-import-und-content-lifecycle/) (Priorität 2) | 6,75 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 11 | [Automation, APIs und Reporting](11-automation-apis-und-reporting/) (Priorität 2) | 6,75 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |
| 12 | [Kosten, Skalierung, Resilienz, Roadmap und Troubleshooting](12-kosten-skalierung-resilienz-und-troubleshooting/) (Priorität 3) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Confluence oder Jira. |

Summe 78,75 Stunden.

## Aufbau eines Moduls

Ordner `NN-kurzname/` mit `README.md`, der Übung `NN.1-….md` (Lernziele, Voraussetzungen, Hintergrund, Grundbegriffe, Aufgaben, Schritt für Schritt, Hinweise, Kontrollfragen, einklappbare Musterlösung, Erweiterungen, Quellen), dem Skript und einem Ordner `beispiele/` mit der echten Ausgabe des Laufs. Die Skripte binden `../lab.sh` ein; `cf_daten.py` erzeugt das erfundene Wiki, `cf_lib.py` enthält die Hilfen. `run_all.sh` führt alle Module aus und schreibt die Beispielausgaben neu. Benötigt: Bash und Python 3 (SQLite ist enthalten); für Teil B eine Testinstanz (Bedingungen und Lizenzen prüfen).

## Hinweise

- Alle Namen, Adressen, Seiten und Zahlen sind erfunden (Domäne `lab.example`).
- Die Skripte arbeiten unter `/tmp/cf41` und räumen am Ende auf.
- Die Ausgaben stammen aus dem Cloud-Container; Zahlen sind Beispielwerte.
- Einige Regeln sind bewusst grobe Modelle (zum Beispiel Modul 03 Schritt 6 und Modul 05 Schritt 2); Grenzen stehen in den Hinweisen der Module.
