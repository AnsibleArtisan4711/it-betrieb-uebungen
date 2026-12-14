# ServiceNow (N34)

Übungsreihe zu ServiceNow: Plattform und ITSM-Einordnung, Instanzen und Architektur, Datenmodell und CMDB, Oberflächen und Portal, ITSM-Kernprozesse, Service Catalog und Knowledge, Flow Designer und IntegrationHub, Scripting und App Engine, Security und Governance, Integrationen und Observability, Reporting sowie Updates, Migration und BCDR. 12 Module, 92 Unterrichtseinheiten zu 45 Minuten, davon 5 Module mit Priorität 2. Keine Prüfungsfragen. Die Aufgabentexte und Kontrollfragen stammen aus dem Lehrplan N34 (Reihe „Lehrplan-Prompts“, Datei `N34-servicenow.md`) und sind unverändert; Hinweise, Musterlösungen und Ergänzungen sind Teil der Ausarbeitung und gekennzeichnet.

> **Prüfstand, ehrlich:** **Als Python- und SQLite-Modell im Cloud-Container ausgeführt (Ubuntu 24.04.5), nicht auf ServiceNow.** Es lief keine ServiceNow-Instanz; die Skripte rechnen mit 60 erfundenen Incidents, Glide-Skripte und Flows wurden nicht ausgeführt. Aussagen zu ServiceNow sind Fachwissen und nicht bestätigt. Es wurde keine externe Quelle gelesen, nur der Excel-Lehrplan. Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md); Anmerkungen zum Lehrplan: [`lehrplan-korrekturen.md`](lehrplan-korrekturen.md).

## Umgebung

Es ist kein eigenes Labor vorgegeben; eine ServiceNow-Entwicklerinstanz für den optionalen Teil der Aufgaben wurde **nicht** aufgebaut. Die Skripte arbeiten unter `/tmp/sn34`.

## Module

| Nr. | Modul | Zeit | Prüfstand |
|---|---|---|---|
| 01 | [ServiceNow Plattform-Übersicht und ITSM Einordnung](01-servicenow-plattform-und-itsm-einordnung/) | 4,5 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 02 | [Instance, Architektur und Deployment](02-instance-architektur-und-deployment/) | 5,25 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 03 | [Datenmodell: Tabellen, CMDB-Grundlagen und Datenqualität](03-datenmodell-cmdb-und-datenqualitaet/) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 04 | [UI/UX: Listen, Formulare, Service Portal und UX](04-ui-ux-listen-formulare-und-portal/) (Priorität 2) | 5,25 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 05 | [ITSM Kernprozesse in ServiceNow](05-itsm-kernprozesse/) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 06 | [Service Catalog, Request Fulfillment und Knowledge](06-service-catalog-fulfillment-und-knowledge/) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 07 | [Automation: Flow Designer, IntegrationHub und Orchestrierung](07-automation-flow-designer-und-integrationhub/) (Priorität 2) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 08 | [Scripting und App Engine](08-scripting-und-app-engine/) (Priorität 2) | 6,75 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 09 | [Security, Zugriff, Compliance und Governance](09-security-zugriff-compliance-und-governance/) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 10 | [Integrationen, APIs und Observability](10-integrationen-apis-und-observability/) (Priorität 2) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 11 | [Reporting, Performance Analytics und Service Reviews](11-reporting-performance-analytics-und-service-reviews/) (Priorität 2) | 5,25 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |
| 12 | [Lifecycle: Updates, Releases, Migration und BCDR](12-lifecycle-updates-migration-und-bcdr/) | 6 h | Skripte als Python- und SQLite-Modell im Container ausgeführt; nichts auf einer ServiceNow-Instanz. |

Summe 69 Stunden.

## Weitere Dateien

- [werkzeuge-einrichten.md](werkzeuge-einrichten.md): Labor und Werkzeuge.
- [befehle-nicht-bestaetigt.md](befehle-nicht-bestaetigt.md) und [lehrplan-korrekturen.md](lehrplan-korrekturen.md).
- Seit dem 14.12.2026 hat jedes Modul „Hintergrund“ und „Schritt für Schritt“.

## Aufbau eines Moduls

Ordner `NN-kurzname/` mit `README.md`, der Übung `NN.1-….md` (Lernziele, Voraussetzungen, Grundbegriffe, Aufgaben, Hinweise, Kontrollfragen, einklappbare Musterlösung, Erweiterungen, Quellen), den Skripten und Beispieldaten des Moduls und einem Ordner `beispiele/` mit den echten Ausgaben der Läufe. Die Skripte der Module liegen im jeweiligen Modulordner und binden `../lab.sh` ein; `sn_daten.py` erzeugt die Beispieldaten. Benötigt: Bash und Python 3 (SQLite ist enthalten); für den optionalen Teil eine Entwicklerinstanz (Bedingungen prüfen).

## Hinweise

- Alle Namen, Adressen, Datensätze und Zahlen sind erfunden (Domäne `lab.example`).
- Die Skripte arbeiten unter `/tmp/sn34` und räumen am Ende auf.
- Die Ausgaben stammen aus dem Cloud-Container; Zahlen sind Beispielwerte.

## Lizenz

- Skripte: MIT, siehe [`LICENSE`](LICENSE)
- Texte: CC BY 4.0, siehe [`LICENSE-DOCS.md`](LICENSE-DOCS.md)

*Lizenz: Text CC BY 4.0, Skripte MIT, siehe `LICENSE-DOCS.md` und `LICENSE` im Kursordner. Alle Personen, Firmen, Zahlen und Termine sind frei erfunden. ServiceNow ist eine Marke der ServiceNow, Inc.; weitere genannte Produkt- und Firmennamen sind Marken der jeweiligen Inhaber; dieses Dokument steht in keiner Verbindung zu diesen Herstellern und enthält keine Prüfungsfragen.*
