# Werkzeuge einrichten (K05)

*Erstellt am 04.12.2026. Nicht ausgeführt.*

Für die meisten Aufgaben genügen Texteditor, Tabellenkalkulation und Papier. Für Programmieraufgaben (Ubuntu oder WSL):

```bash
sudo apt update
sudo apt install python3 python3-venv git pandoc
python3 -m venv ~/k05-venv
source ~/k05-venv/bin/activate
pip install pyyaml markdown
mkdir -p ~/k05-arbeit
cd ~/k05-arbeit
```

| Werkzeug | gebraucht für |
|---|---|
| Python 3 | alle Skriptaufgaben |
| PyYAML | viele Beispiele ab Modul 05 |
| Paket `markdown`, Pandoc | Modul 11 |
| Git | Modul 10 |

Mermaid-Diagramme (Modul 09) lassen sich zum Beispiel in einer Markdown-Datei auf GitHub oder in einem Editor mit Mermaid-Vorschau ansehen.

## Aufräumen

`deactivate`; bei Bedarf `rm -rf ~/k05-venv ~/k05-arbeit` (vorher prüfen, dass dort nichts Eigenes liegt, das du behalten willst).
