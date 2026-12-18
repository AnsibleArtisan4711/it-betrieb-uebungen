#!/usr/bin/env bash
# Modul 3: Seitenbearbeitung, Templates und Content-Qualität. Modelle mit einem erfundenen Wiki; es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Speicherformat lesen: Makros einer Seite aus dem XML ziehen (echt: Python-XML)"
python3 - <<'PY'
from cf_lib import *
r = parse(q('select body from pages where id=3')[0][0])
for m in r.iter('{%s}structured-macro' % NS['ac']): print('Makro:', m.get('{%s}name' % NS['ac']))
print('Absätze:', len(r.findall('p')), 'Listenpunkte:', len(r.findall('.//li')))
PY
step "2. Seitenstruktur prüfen: Überschriften und Länge"
python3 - <<'PY'
from cf_lib import *
for pid, t, b in q('select id,title,body from pages order by id'):
    r = parse(b); text = ''.join(r.itertext())
    print('%-36s %4d Zeichen  Überschriften %d' % (t, len(text), len(r.findall('h1')) + len(r.findall('h2'))))
PY
step "3. Template: Platzhalter ersetzen (Meeting-Notizen)"
python3 - <<'PY'
from cf_lib import *
vorlage = '<h1>Meeting {datum}</h1><p>Teilnehmer: {teilnehmer}</p><p>Beschlüsse: {beschluesse}</p>'
print(vorlage.format(datum='2026-12-18', teilnehmer='anna, ben', beschluesse='keine'))
print('Fehlende Platzhalter lösen hier einen Fehler aus; im echten Produkt füllt die Vorlage Felder per Oberfläche.')
PY
step "4. Content-Qualität: Platzhalter und offene Arbeiten finden"
python3 - <<'PY'
from cf_lib import *
for pid, t, b in q('select id,title,body from pages order by id'):
    f = [w for w in ('TODO', 'TBD', 'XXX') if w in b]
    if f: print('%-36s enthält %s' % (t, f))
PY
step "5. Links prüfen: relative und alte Links (Modell, ohne Netz)"
python3 - <<'PY'
from cf_lib import *
import re
for pid, t, b in q('select id,title,body from pages order by id'):
    for h in re.findall(r'href="([^"]+)"', b):
        print('%-36s %-28s %s' % (t, h, 'absolut' if h.startswith('http') else 'relativ, Ziel prüfen'))
PY
step "6. Lesbarkeit: Seiten mit nur einem Absatz ohne Gliederung"
python3 - <<'PY'
from cf_lib import *
for pid, t, b in q('select id,title,body from pages where status="current" order by id'):
    r = parse(b)
    if not r.findall('h1') and not r.findall('.//li') and not list(r.iter('{%s}structured-macro' % NS['ac'])): print('einfach gebaut:', t)
PY
step "7. Versionsvergleich als Modell: zwei Textfassungen mit difflib"
python3 - <<'PY'
from cf_lib import *
import difflib
a = ['Konto prüfen', 'Zertifikat prüfen']; b = ['Konto prüfen', 'Zertifikat prüfen', 'Neu anmelden']
for l in difflib.unified_diff(a, b, 'v1', 'v2', lineterm=''): print(l)
PY
step "8. Qualitätsliste: Seiten nach Alter sortieren"
python3 - <<'PY'
from cf_lib import *
for t, g in q('select title,geaendert from pages where status="current" order by geaendert limit 5'): print('%-40s %s (%d Tage)' % (t, g, tage(g)))
PY
