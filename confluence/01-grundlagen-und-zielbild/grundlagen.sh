#!/usr/bin/env bash
# Modul 1: Confluence Grundlagen, Einsatzszenarien und Zielbild. Modelle mit einem erfundenen Wiki (SQLite, Python); es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Einsatzszenarien: Anforderungen dem passenden Werkzeug zuordnen (Regelmodell)"
python3 - <<'PY'
from cf_lib import *
for a, w in [('Betriebshandbuch mit Versionen und Freigabe', 'Confluence (Seiten, Spaces)'), ('Störungen mit Fristen bearbeiten', 'Ticketsystem (nicht Confluence)'), ('Dateien gemeinsam ablegen und versionieren', 'Dateiablage oder Git'), ('Meeting-Notizen und Beschlüsse sammeln', 'Confluence (Vorlage Meeting-Notizen)')]: print('%-50s -> %s' % (a, w))
print('Die Zuordnung ist ein Gedankenmodell; Funktionen und Pläne des echten Produkts wurden nicht geprüft.')
PY
step "2. Zielbild: Spaces, Seiten und Inhalte zählen (echte SQL-Abfrage)"
python3 - <<'PY'
from cf_lib import *
for k, n, t in q('select s.key, s.name, s.typ from spaces s order by key'): print('%-6s %-20s %-10s Seiten: %d' % (k, n, t, q('select count(*) from pages where space=?', k)[0][0]))
print('Seiten gesamt:', q('select count(*) from pages')[0][0])
PY
step "3. Seitenbaum: eine Wissensstruktur als Baum ausgeben"
python3 - <<'PY'
from cf_lib import *
baum('IT')
PY
step "4. Begriffe: Seitenstatus zählen (current, draft, archived)"
python3 - <<'PY'
from cf_lib import *
for st, n in q('select status, count(*) from pages group by status order by 1'): print('%-10s %d' % (st, n))
print('Vorsicht: Die Statusnamen sind Modellbegriffe; die echten Zustände (Entwurf, veröffentlicht, archiviert) heißen im Produkt anders oder anders umgesetzt.')
PY
step "5. Rollen im Zielbild: Gruppen und Nutzer (echte Auswertung)"
python3 - <<'PY'
from cf_lib import *
for g, n in q('select gruppe, count(*) from users group by gruppe order by 1'): print('%-10s %d' % (g, n))
print('Inaktive Konten:', [r[0] for r in q('select name from users where aktiv=0')])
PY
step "6. Kennzahlen: Seitenaufrufe je Space und wenig genutzte Seiten"
python3 - <<'PY'
from cf_lib import *
for k, n in q('select space, sum(ansichten) from pages group by space order by 2 desc'): print('%-6s %5d Aufrufe' % (k, n))
print('Seiten unter 10 Aufrufen:', [r[0] for r in q('select title from pages where ansichten<10 order by id')])
PY
step "7. Atlassian-Ökosystem im Überblick (Fachwissen, nicht geprüft)"
python3 - <<'PY'
from cf_lib import *
for a, b in [('Jira', 'Vorgänge, hier verlinkt aus Seiten'), ('Jira Service Management', 'Portal und Wissensartikel (Kurs N33)'), ('Confluence', 'Wissen und Dokumentation')]: print('%-26s %s' % (a, b))
print('Namen, Pläne und Funktionsumfang der Produkte ändern sich; in der Atlassian-Dokumentation nachlesen.')
PY
step "8. Anti-Patterns: Seiten ohne Label und Seiten mit TODO finden"
python3 - <<'PY'
from cf_lib import *
print('ohne Label:', [r[0] for r in q('select title from pages where id not in (select page from labels) order by id')])
print('mit TODO:', [r[0] for r in q("select title from pages where body like '%TODO%'")])
PY
