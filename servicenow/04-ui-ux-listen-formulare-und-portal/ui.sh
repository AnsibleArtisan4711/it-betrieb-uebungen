#!/usr/bin/env bash
# Modul 4: UI/UX: Listen, Formulare, Portal. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Listen-Design: Filter und Sortierung auf Incidents (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
print('Offene Incidents Prio 1 und 2, nach Priorität sortiert:')
for r in db.execute("select number, prio, grp from incident where state in ('New','In Progress') and prio <= 2 order by prio, number limit 5"): print(' ', r)
PY
step "2. Formulare und UI Policies: Feld sichtbar oder Pflicht je Zustand (Regelmodell)"
python3 - <<'PY'
def policy(z):
    return {'Resolved': 'Lösungsnotiz Pflicht und sichtbar', 'On Hold': 'Grund für Wartestatus Pflicht'}.get(z, 'keine Zusatzfelder')
for z in ('New', 'On Hold', 'Resolved'): print('%-10s -> %s' % (z, policy(z)))
PY
step "3. Client-Validierung: Eingaben prüfen wie ein onSubmit-Skript (Modell, kein Client Script)"
python3 - <<'PY'
def pruefe(f):
    fehler = []
    if len(f.get('kurz', '')) < 10: fehler.append('Kurzbeschreibung zu kurz')
    if f.get('prio') == 1 and not f.get('auswirkung'): fehler.append('Auswirkung fehlt bei Prio 1')
    return fehler or ['ok']
for f in [dict(kurz='VPN geht nicht', prio=3), dict(kurz='kaputt', prio=1)]: print(f, '->', pruefe(f))
PY
step "4. Service Portal: Klickpfade bewerten (Rechnung)"
python3 - <<'PY'
for n, k in [('Suche nach Stichwort', 2), ('Kategorie, Katalogeintrag', 3), ('Katalog mit 60 Einträgen auf einer Seite', 1)]: print('%-42s %d Klicks%s' % (n, k, ' (unübersichtlich)' if k == 1 else ''))
PY
step "5. Workspaces und Datenbindung: Spalten eines Listenfensters festlegen (Modell)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
spalten = ['number', 'prio', 'state', 'grp']
for r in db.execute('select %s from incident order by number limit 3' % ', '.join(spalten)): print(dict(zip(spalten, r)))
PY
step "6. Approvals und UX: Vertretung bei Abwesenheit (echte Auswahl)"
python3 - <<'PY'
gen = {'anna': 'ben', 'dora': None}; abw = {'anna'}
for n in ('anna', 'dora', 'clara'):
    print('%-6s -> %s' % (n, 'Vertretung ' + gen[n] if n in abw and gen.get(n) else ('keine Vertretung, Eskalation' if n in abw else 'selbst')))
PY
step "7. Accessibility und Standards: Pflichtangaben an Formularfeldern prüfen (echte Prüfung)"
python3 - <<'PY'
felder = [dict(name='kurz', label='Kurzbeschreibung', hilfe=True), dict(name='x1', label='', hilfe=False)]
for f in felder: print('%-6s Beschriftung %s, Hilfetext %s' % (f['name'], 'ok' if f['label'] else 'FEHLT', 'ok' if f['hilfe'] else 'fehlt'))
PY
step "8. Fehlerbilder: Konflikte zwischen UI Policies finden (echte Prüfung)"
python3 - <<'PY'
regeln = [('R1', 'feld_a', 'sichtbar'), ('R2', 'feld_a', 'ausgeblendet'), ('R3', 'feld_b', 'pflicht')]
from collections import defaultdict
d = defaultdict(list)
for n, f, a in regeln: d[f].append((n, a))
for f in sorted(d): print('%-8s %s' % (f, 'KONFLIKT ' + str(d[f]) if len({a for _, a in d[f]}) > 1 and {'sichtbar', 'ausgeblendet'} <= {a for _, a in d[f]} else 'ok'))
PY
