# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle geprüft, nicht ausgeführt; **L** = real in der Testumgebung ausgeführt (Python 3); **–** = weder noch.

| Modul | Aussage oder Befehl | Status | Was zu prüfen ist |
|---|---|---|---|
| 02 | Paketnamen der PHP-Erweiterungen unter Ubuntu 24.04; Verzeichnis für den Webserver; Verhalten des Web-Installers; Bestand der Beispielkonten | – | Beim ersten Lauf dokumentieren |
| 02 | aktuelle GLPI-Version und ihre Anforderungen (Quelle: Stand 13.11.2026) | Q (Dokumentation gelesen) | Version beim Aufbau notieren |
| 03 | Menüpfade für Standorte, Hersteller, Status, Beziehungen in GLPI | – | Im Labor ausprobieren |
| 04 | CSV-Import-Dialog, Feldzuordnung, Zeichensatz | – | Im Labor ausprobieren |
| 04, 07 | Prüfskripte `datenqualitaet.py`, `inventur.py` | L (Python) | – |
| 05 | GLPI Agent: Installation, URL-Pfad, unterstützte Betriebssysteme, Plugin „GLPI Inventory“ oder natives Inventar | – | In der Agent-Dokumentation nachlesen |
| 06 | Profilnamen und Rechte (Techniker, Self-Service) | – | Im Labor prüfen |
| 08 | `mysqldump`/`mysql`-Aufrufe im Zusammenhang mit GLPI; Pfade der Dateisicherung | – | Im Labor prüfen |
| alle | Hyper-V-Schritte, Netplan, hosts-Dateien | – | nicht ausgeführt |

Die Liste ist aus den Warnhinweisen der Module zusammengestellt und **nicht vollständig**; maßgeblich ist der Text der jeweiligen Übung („nicht bestätigt“).

**Nachtrag 18.12.2026:** die Ausgabe entsprach `beispiele/` ohne Abweichung Nicht ausgeführt: GLPI, Ubuntu, Hyper-V, Windows, Agenten, SNMP, CSV-Import in GLPI, Schreib- und Planungsaufgaben.  Es wurde keine externe Quelle gelesen.
