# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf in den Hyper-V-VMs: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle gelesen; **L** = im Labor (Container) ausgeführt; **–** = weder noch.

| Modul | Befehl oder Aussage | Status | Nächster Schritt |
|---|---|---|---|
| alle | Aufbau einer **ServiceNow-Entwicklerinstanz** mit Testbenutzern | – | nach Wunsch aufbauen; die Skripte brauchen sie nicht |
| alle | Alle **Aussagen zu ServiceNow** (Funktionsnamen, Releases, Lizenzen, Limits, Verhalten, Rollen, Tabellen- und Feldnamen, Schnittstellen) | **nicht ausgeführt, nicht bestätigt**; Fachwissen | in einer Entwicklerinstanz und der Herstellerdokumentation prüfen |
| 01 bis 12 | `bash`, `python3` mit `sqlite3` (Modelle auf 60 erfundenen Incidents und 8 Konfigurationsobjekten aus `sn_daten.py`) | **echt** ausgeführt (Ubuntu 24.04.5, Container); die Skripte **modellieren** Rechnungen und Entscheidungsregeln, sie sind keine ServiceNow-Instanz | auf einem beliebigen Linux-System wiederholen |
| 08 | Glide-API, Business Rules, Script Includes, Client Scripts (JavaScript) | **nicht ausgeführt**; die Beispiele sind Python-Modelle | in einer Entwicklerinstanz üben |
| 07 | Flow Designer, IntegrationHub, MID Server, Orchestrierung | **nicht ausgeführt**; nur Konzeptmodelle in Python | in einer Entwicklerinstanz üben |
| 10 | Lokaler HTTP-Testserver auf `127.0.0.1:18134` (Python) und Aufrufe mit `urllib` | **echt** ausgeführt; **kein** ServiceNow-Dienst, Pfade und Felder erfunden | gegen die echte REST-API mit Testtoken üben |
| 02, 12 | Wartungsfenster, Update Sets, Sicherung und Wiederherstellung | Termine, Zahlen und Abläufe sind **erfunden**; die Sicherung ist eine Dateikopie einer SQLite-Datei mit Prüfsumme, keine Instanzsicherung | Verfahren der Plattform in der Dokumentation prüfen |

**Nachtrag 14.12.2026:** Alle zwölf Skripte wurden im Cloud-Container erneut ausgeführt; die Ausgaben sind mit `beispiele/` identisch. Die Selbstversuche mit eigenen SQLite-Abfragen (Module 01, 03, 05, 11) wurden dort einzeln ausgeführt. Menüwege, Glide-Aufrufe, Flow-Designer-Schritte und Plattform-APIs sind weiter nicht bestätigt; die Angaben zur Entwicklerinstanz stammen aus der ServiceNow-Dokumentation und Community-Beiträgen (14.12.2026) und sind nicht in einer Instanz geprüft.
