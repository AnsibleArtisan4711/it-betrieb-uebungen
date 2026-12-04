# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf in den Hyper-V-VMs: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle gelesen; **L** = im Labor (Container) ausgeführt; **–** = weder noch.

| Modul | Befehl oder Aussage | Status | Nächster Schritt |
|---|---|---|---|
| alle | Aufbau einer **Jira-Service-Management-Testinstanz** mit Testprojekt, Confluence und Assets | – | nach Wunsch aufbauen; die Skripte brauchen es nicht |
| alle | Alle **Aussagen zu Jira, Jira Service Management, Confluence und Assets** (Funktionsnamen, Lizenzen, Limits, Verhalten, Rollen, Schnittstellen) | **nicht ausgeführt, nicht bestätigt**; Fachwissen | in einer Testinstanz und der Atlassian-Dokumentation prüfen |
| 01 bis 12 | `bash`, `python3` mit `sqlite3` (Modelle auf 60 erfundenen Tickets aus `jsm_daten.py`) | **echt** ausgeführt (Ubuntu 24.04.5, Container); die Skripte **modellieren** Rechnungen und Entscheidungsregeln, sie sind kein Jira | auf einem beliebigen Linux-System wiederholen |
| 04, 09 | JQL-Abfragen (als Text im Skript) | **nicht ausgeführt**; Syntax und Feldnamen sind Fachwissen; die gleiche Auswertung läuft als SQL auf den Beispieltickets **echt** | im Jira-Filter-Editor einer Testinstanz prüfen |
| 10 | Lokaler HTTP-Testserver auf `127.0.0.1:18133` (Python) und Aufrufe mit `urllib` | **echt** ausgeführt; **kein** Jira-Dienst, Pfade und Felder erfunden | gegen die echte REST-API mit Testtoken üben |
| 04, 07, 12 | Automation-Regeln, Workflows, Lizenzkosten | Zahlen und Regeln sind **erfunden**; es lief keine Automation | in der Testinstanz nachbauen |

## Ergänzt mit den Schritt-für-Schritt-Anleitungen (04.12.2026)

Teil A: alle zwölf Skripte am 04.12.2026 erneut im Container ausgeführt, Ausgaben gleich wie in `beispiele/`. Teil B wurde **nicht** ausgeführt.

| Modul | Aussage oder Schritt | Status | Was zu prüfen ist |
|---|---|---|---|
| alle | Menüpfade in Teil B | – (nur Anlegen von Projekt, Request types, SLAs gegen Atlassian-Seiten oder Suchauszüge gelesen, teils für ältere bzw. Data-Center-Fassungen) | Beschriftungen in der Testinstanz notieren |
| 01, 02 | Free-Plan: bis 3 Agenten, keine Bearbeitung von Rechten und Rollen | Q (Suchauszug) | aktuelle Bedingungen |
| 04, 09 | JQL-Beispiele | – | im Filter-Editor |
| 08 | Verfügbarkeit von Assets je Plan | – | Preisseite |
| 10 | `curl` gegen `/rest/api/3/myself` und `/rest/api/3/issue/…` | – | mit Testtoken |
| 12 | CSV-Import | – | in der Testinstanz |
