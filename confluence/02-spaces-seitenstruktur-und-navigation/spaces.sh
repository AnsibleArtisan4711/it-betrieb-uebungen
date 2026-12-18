#!/usr/bin/env bash
# Modul 2: Spaces, Seitenstruktur und Navigation. Modelle mit einem erfundenen Wiki; es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Space-Typen: team und persönlich unterscheiden (echte Abfrage)"
python3 - <<'PY'
from cf_lib import *
for k, n, t, o in q('select key,name,typ,owner from spaces order by key'): print('%-6s %-20s %-11s Eigentümer %s' % (k, n, t, o))
PY
step "2. Seitenbaum je Space ausgeben"
python3 - <<'PY'
from cf_lib import *
for k in ['IT', 'KB']: print('[%s]' % k); baum(k)
PY
step "3. Tiefe des Baums messen (Navigation soll flach bleiben)"
python3 - <<'PY'
from cf_lib import *
def tiefe(pid):
    p = q('select parent from pages where id=?', pid)[0][0]
    return 0 if p is None else 1 + tiefe(p)
for pid, t in q('select id,title from pages order by id'):
    if tiefe(pid) >= 2: print('Tiefe %d: %s' % (tiefe(pid), t))
print('Maximale Tiefe:', max(tiefe(r[0]) for r in q('select id from pages')))
PY
step "4. Waisen finden: Seiten mit nicht vorhandenem Elternteil"
python3 - <<'PY'
from cf_lib import *
ids = {r[0] for r in q('select id from pages')}
w = [r for r in q('select id,title,parent from pages') if r[2] is not None and r[2] not in ids]
print('Waisen:', w or 'keine')
PY
step "5. Namensschema der Seitentitel prüfen (Muster: Runbook <Thema>)"
python3 - <<'PY'
from cf_lib import *
import re
for t, in q("select title from pages where title like 'Runbook%' order by id"): print('%-40s %s' % (t, 'ok' if re.fullmatch(r'Runbook [A-ZÄÖÜ][\w\- ]+', t) else 'prüfen'))
PY
step "6. Breadcrumb: Pfad einer Seite von der Startseite aus"
python3 - <<'PY'
from cf_lib import *
def pfad(pid):
    t, p = q('select title,parent from pages where id=?', pid)[0]
    return (pfad(p) if p else []) + [t]
print(' > '.join(pfad(3)))
PY
step "7. Startseite und Verlinkung: Seiten ohne eingehende Verweise (Modell)"
python3 - <<'PY'
from cf_lib import *
import re
alle = {t for t, in q('select title from pages')}
links = ' '.join(b for b, in q('select body from pages'))
print('Titel nicht im Text anderer Seiten erwähnt: (einfaches Modell, Verlinkung wird nicht aufgelöst)')
print([t for t in sorted(alle) if links.count(t) == 0][:5])
PY
step "8. Archivierung planen: Spaces mit seit über 365 Tagen unveränderten Seiten"
python3 - <<'PY'
from cf_lib import *
for k, in q('select key from spaces order by key'):
    alt = [t for t, g in q('select title,geaendert from pages where space=?', k) if tage(g) > 365]
    n = q('select count(*) from pages where space=?', k)[0][0]
    print('%-6s %d von %d Seiten älter als 365 Tage' % (k, len(alt), n))
PY
