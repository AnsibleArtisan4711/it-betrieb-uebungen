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
