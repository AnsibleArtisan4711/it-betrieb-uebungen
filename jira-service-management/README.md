# Jira Service Management (N33)

Übungsreihe zu Jira Service Management: ITSM-Grundlagen, Serviceprojekte und Rollen, Portal und Formulare, Queues, SLAs und Automatisierung, Wissensmanagement mit Confluence, Incident- und Major-Incident-Management, Problem-, Change- und Release-Workflows, Assets und Service Mapping, Reporting, Integrationen und APIs, Security und Governance sowie Betrieb, Migration und Verbesserung. 12 Module, 87 Unterrichtseinheiten zu 45 Minuten, davon 5 Module mit Priorität 2. Keine Prüfungsfragen. Die Aufgabentexte und Kontrollfragen stammen aus dem Lehrplan N33 (Reihe „Lehrplan-Prompts“, Datei `N33-jira-service-management.md`) und sind unverändert; Hinweise, Musterlösungen und Ergänzungen sind Teil der Ausarbeitung und gekennzeichnet.

> **Prüfstand, ehrlich:** **Als Python- und SQLite-Modell im Cloud-Container ausgeführt (Ubuntu 24.04.5), nicht auf Jira Service Management.** Es lief kein Jira und kein Confluence; die Skripte rechnen mit 60 erfundenen Tickets, JQL steht als Text. Aussagen zu Atlassian-Diensten sind Fachwissen und nicht bestätigt. Es wurde keine externe Quelle gelesen, nur der Excel-Lehrplan. Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md); Anmerkungen zum Lehrplan: [`lehrplan-korrekturen.md`](lehrplan-korrekturen.md).

> **04.12.2026:** Alle zwölf Module um „Hintergrund“ und „Schritt für Schritt“ ergänzt (Teil A Modell, Teil B eigene Testinstanz, **nicht ausgeführt**). Neu: [`werkzeuge-einrichten.md`](werkzeuge-einrichten.md).

## Umgebung

Es ist kein eigenes Labor vorgegeben; eine Jira-Service-Management-Testinstanz für den optionalen Teil der Aufgaben wurde **nicht** aufgebaut. Die Skripte arbeiten unter `/tmp/jsm33`.

## Module

| Nr. | Modul | Zeit | Prüfstand |
|---|---|---|---|
| 01 | [Jira Service Management (JSM) und ITSM Grundlagen](01-jsm-und-itsm-grundlagen/) | 4,5 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 02 | [Serviceprojekte, Rollen und Betriebsmodell](02-serviceprojekte-rollen-und-betriebsmodell/) | 5,25 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 03 | [Portal, Request Types und Formulare](03-portal-request-types-und-formulare/) | 5,25 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 04 | [Queues, SLAs und Automatisierung](04-queues-slas-und-automatisierung/) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 05 | [Wissensmanagement mit Confluence](05-wissensmanagement-mit-confluence/) (Priorität 2) | 4,5 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 06 | [Incident und Major Incident Management in JSM](06-incident-und-major-incident-management/) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 07 | [Problem-, Change- und Release-Workflows](07-problem-change-und-release-workflows/) (Priorität 2) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 08 | [Assets (CMDB) und Service Mapping](08-assets-cmdb-und-service-mapping/) (Priorität 2) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 09 | [Reporting, Dashboards und Service Reviews](09-reporting-dashboards-und-service-reviews/) (Priorität 2) | 5,25 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 10 | [Integrationen, APIs und Observability](10-integrationen-apis-und-observability/) (Priorität 2) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 11 | [Security, Compliance und Governance](11-security-compliance-und-governance/) | 5,25 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |
| 12 | [Skalierung, Betrieb, Migration und Continuous Improvement](12-skalierung-betrieb-migration-und-verbesserung/) (Priorität 3) | 5,25 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf Jira Service Management oder Confluence. |

Summe 65,25 Stunden.

## Aufbau eines Moduls

Ordner `NN-kurzname/` mit `README.md`, der Übung `NN.1-….md` (Lernziele, Voraussetzungen, Grundbegriffe, Aufgaben, Hinweise, Kontrollfragen, einklappbare Musterlösung, Erweiterungen, Quellen), den Skripten und Beispieldaten des Moduls und einem Ordner `beispiele/` mit den echten Ausgaben der Läufe. Die Skripte der Module liegen im jeweiligen Modulordner und binden `../lab.sh` ein; `jsm_daten.py` erzeugt die Beispieltickets. Benötigt: Bash und Python 3 (SQLite ist enthalten); für den optionalen Teil eine Testinstanz (Bedingungen und Lizenzen prüfen).

## Hinweise

- Alle Namen, Adressen, Tickets und Zahlen sind erfunden (Domäne `lab.example`).
- Die Skripte arbeiten unter `/tmp/jsm33` und räumen am Ende auf.
- Die Ausgaben stammen aus dem Cloud-Container; Zahlen sind Beispielwerte.

## Lizenz

- Skripte: MIT, siehe [`LICENSE`](LICENSE)
- Texte: CC BY 4.0, siehe [`LICENSE-DOCS.md`](LICENSE-DOCS.md)

*Lizenz: Text CC BY 4.0, Skripte MIT, siehe `LICENSE-DOCS.md` und `LICENSE` im Kursordner. Alle Personen, Firmen, Zahlen und Termine sind frei erfunden. Atlassian, Jira, Jira Service Management, Confluence und Trello sind Marken der Atlassian Corporation; weitere genannte Produkt- und Firmennamen sind Marken der jeweiligen Inhaber; dieses Dokument steht in keiner Verbindung zu diesen Herstellern und enthält keine Prüfungsfragen.*
