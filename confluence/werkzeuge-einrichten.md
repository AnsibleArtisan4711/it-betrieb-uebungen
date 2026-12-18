# Werkzeuge einrichten (N41)

*Erstellt am 18.12.2026. Nicht ausgeführt.*

## Für Teil A (Modell)

Bash und Python 3 (SQLite ist enthalten), zum Beispiel Ubuntu unter WSL:

```bash
sudo apt update
sudo apt install python3
cd 01-grundlagen-und-zielbild
bash grundlagen.sh
```

Die Skripte arbeiten unter `/tmp/cf41` und räumen selbst auf. Modul 09 Schritt 6 nutzt SQLite FTS5; falls dein Python das nicht enthält, bricht dieser Schritt ab.

## Für Teil B (Testinstanz, freiwillig)

| Was | Hinweis |
|---|---|
| Atlassian-Konto | mit eigener Adresse; Kennwort und Bestätigung selbst eingeben |
| Confluence Cloud, Free-Plan | Grenzen vorher prüfen; laut Atlassian-Seite lassen sich Berechtigungen und Seitenbeschränkungen im Free-Plan nicht anpassen |
| Zweites Testkonto | für Modul 05 und 06 |
| Browser | privates Fenster für die Sicht eines zweiten Kontos |

Beschriftungen ändern sich; die Menüwege der Module wurden nur aus Suchauszügen gelesen und nicht ausgeführt. Nur erfundene Daten verwenden, keine kostenpflichtige Testphase ohne bewusste Entscheidung starten.

## Quellen

- [Create a space](https://support.atlassian.com/confluence-cloud/docs/create-a-blank-space/)
- [Add or remove page restrictions](https://confluence.atlassian.com/confcloud/page-restrictions-724764891.html)
- [Use labels to organize content](https://support.atlassian.com/confluence-cloud/docs/use-labels-to-organize-your-content/)

## Aufräumen

Testspaces löschen und API-Token widerrufen.
