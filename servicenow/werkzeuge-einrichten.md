# Labor und Werkzeuge einrichten

*Erstellt am 14.12.2026. Die Skripte wurden im Cloud-Container ausgeführt; eine ServiceNow-Instanz wurde nicht verwendet.*

## Arbeitsumgebung

| Name | Rolle |
|---|---|
| Arbeitsrechner | Bash, Python 3 und SQLite für die Modelle (`python3 --version`) |
| Entwicklerinstanz (optional) | Personal Developer Instance (PDI) von ServiceNow, **nie produktiv** |

## Entwicklerinstanz (optional)

Laut ServiceNow-Dokumentation sind PDIs für Mitglieder des Developer Program kostenlos, nicht für den produktiven Einsatz erlaubt und pro Mitglied auf eine Instanz begrenzt. Die Instanz wird über `developer.servicenow.com` angefordert (**Request Instance**). Bei Inaktivität hibernieren PDIs; nach zehn Tagen Inaktivität werden sie laut Dokumentation zurückgesetzt und neu vergeben. Ein Community-Beitrag nennt ab dem 11.07.2026 geänderte Reclamation-Regeln; **vor der Nutzung die aktuellen Bedingungen lesen**, ausdrücklich auch, was als Anmeldung zählt. Eigene Arbeit regelmäßig als Update Set sichern.

## Vorbereiten

1. Für die Skripte genügen Bash, Python 3 und das Modul `sqlite3` (Teil von Python). Es ist keine Anmeldung und kein Netz nötig; nur `integration.sh` startet kurz einen lokalen Testserver auf `127.0.0.1:18134`.
2. Für die Schritte „In einer Entwicklerinstanz“: PDI anfordern, mit dem Administratorkonto anmelden. Menüwege wurden nicht gelesen und stehen deshalb nicht in den Texten.

## Testdaten

`sn_daten.py` erzeugt in `/tmp/sn34` eine SQLite-Datei mit 60 erfundenen Incidents und acht CMDB-Objekten (fester Zufallsstartwert, daher bei jedem Lauf gleich). Eigene Versuche gehören nach `/tmp/sn34x`.

## Aufräumen

`rm -r /tmp/sn34 /tmp/sn34x`. In der PDI: Testdaten und Testkonfigurationen nach der Übung entfernen oder als Update Set sichern.
