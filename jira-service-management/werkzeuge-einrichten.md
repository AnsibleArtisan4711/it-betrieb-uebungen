# Werkzeuge einrichten (N33)

*Erstellt am 04.12.2026. Nicht ausgeführt.*

## Für Teil A (Modell)

Bash und Python 3 (SQLite ist enthalten), zum Beispiel Ubuntu unter WSL:

```bash
sudo apt update
sudo apt install python3
cd 01-jsm-und-itsm-grundlagen
bash grundlagen.sh
```

Die Skripte arbeiten unter `/tmp/jsm33` und räumen selbst auf.

## Für Teil B (Testinstanz, freiwillig)

| Was | Hinweis |
|---|---|
| Atlassian-Konto | mit eigener Adresse; Kennwort und Bestätigung selbst eingeben |
| Jira Service Management, Free-Plan | laut Preisseite bis zu 3 Agenten (Stand 04.12.2026); Grenzen vorher prüfen |
| Confluence, Free-Plan | für Modul 05 |
| Browser | privates Fenster für die Kundensicht |

Beschriftungen ändern sich: Atlassian nennt in neueren Oberflächen Projekte teils „Spaces“ und Issues „Work items“. Im Free-Plan lassen sich Projektrechte und Rollen nicht bearbeiten.

Nur erfundene Daten verwenden, keine kostenpflichtige Testphase ohne bewusste Entscheidung starten.

## Quellen

- [Preise Jira Service Management](https://www.atlassian.com/software/jira/service-management/pricing)
- [Create and edit a service project](https://confluence.atlassian.com/display/SERVICEDESKCLOUD/Create+and+edit+a+service+project)
- [Create and edit a project (Einschränkungen im Free-Plan)](https://confluence.atlassian.com/adminjiracloud/create-and-edit-a-project-844500729.html)

## Aufräumen

Testprojekt löschen und API-Token widerrufen.
