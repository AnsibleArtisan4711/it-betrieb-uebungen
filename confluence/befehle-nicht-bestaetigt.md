# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle gelesen; **L** = im Labor (Container) ausgeführt; **–** = weder noch.

| Modul | Befehl oder Aussage | Status | Nächster Schritt |
|---|---|---|---|
| alle | Aufbau einer **Confluence-Testinstanz** | – | nach Wunsch aufbauen; die Skripte brauchen sie nicht |
| alle | Alle **Aussagen zu Confluence und Jira** (Funktionsnamen, Pläne, Preise, Limits, Verhalten, Schnittstellen) | **nicht ausgeführt, nicht bestätigt**; Fachwissen | in einer Testinstanz und der Atlassian-Dokumentation prüfen |
| 01 bis 12 | `bash`, `python3` mit `sqlite3` (Modelle am erfundenen Wiki aus `cf_daten.py`) | **echt** ausgeführt (Ubuntu 24.04, Container); die Skripte **modellieren**, sie sind kein Confluence | auf einem beliebigen Linux-System wiederholen |
| 03 | Speicherformat mit Platzhalter-Namensräumen (`example.invalid`) | **L** (Python-XML); die echten Namensräume und Elemente sind **nicht** gelesen | echtes Speicherformat einer Testseite ansehen |
| 05 | Seitenbeschränkungen: Ansicht wird vererbt, Bearbeitung nicht; Beschränkungen überschreiben Space-Rechte nicht; Free-Plan ohne anpassbare Rechte | **Q** (Atlassian-Seite, nur als Suchauszug gelesen) | in einer Testinstanz prüfen |
| 02, 05, 09 | Menüwege: Create > Space; Symbol Beschränkungen; Details-Symbol > Labels | **Q** (Suchauszüge), **nicht ausgeführt** | in der Testinstanz notieren |
| 09 | CQL-Beispiele (als Text) | **nicht ausgeführt**; nur Formprüfung | im Suchfeld mit CQL einer Testinstanz prüfen |
| 09 | SQLite FTS5 (Volltext) | **L** | – |
| 11 | Lokaler Mock-Server (Python, `127.0.0.1`, freier Port) und `urllib` | **L**; **kein** Confluence-Dienst, Pfade und Felder nach Fachwissen | gegen die echte REST-API mit Testtoken üben |
| 12 | Preise, Sicherungsabstand, RPO und RTO | **erfundene** Beispielwerte | eigene Werte einsetzen |

## Alle Module (Teil B)

| Modul | Aussage oder Schritt | Status | Was zu prüfen ist |
|---|---|---|---|
| alle | Teil B (Testinstanz) | – (nicht ausgeführt) | Beschriftungen in der Testinstanz notieren |
