#!/usr/bin/env bash
# Modul 10: Migration, Import und Content-Lifecycle. Modelle mit einem erfundenen Wiki; es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Inventar vor der Migration: Seiten je Space und Status"
python3 - <<'PY'
from cf_lib import *
for k, st, n in q('select space,status,count(*) from pages group by 1,2 order by 1,2'): print('%-6s %-9s %d' % (k, st, n))
PY
step "2. Bereinigung: Kandidaten zum Löschen oder Archivieren"
python3 - <<'PY'
from cf_lib import *
for t, g, a in q('select title,geaendert,ansichten from pages where (julianday("2026-12-18")-julianday(geaendert))>730 or ansichten<5 order by 1'): print('%-32s geändert %s, %d Aufrufe' % (t, g, a))
PY
step "3. Mapping: alte Space-Schlüssel auf neue (Tabelle prüfen)"
python3 - <<'PY'
from cf_lib import *
m = {'IT': 'IT', 'KB': 'KB', 'ALT': 'ARCH', 'PERS': 'HR'}
neu = [v for v in m.values()]
print('Doppelte Ziele:', {v for v in neu if neu.count(v) > 1} or 'keine'); print('Nicht vorhandene Quellen:', [k for k in m if not q('select 1 from spaces where key=?', k)])
PY
step "4. Import aus Markdown: einfache Umwandlung in Speicherformat (Modell)"
python3 - <<'PY'
from cf_lib import *
import re
md = '# Titel\nAbsatz\n- Punkt A\n- Punkt B'
out = []
for z in md.split('\n'):
    out.append('<h1>%s</h1>' % z[2:] if z.startswith('# ') else '<li>%s</li>' % z[2:] if z.startswith('- ') else '<p>%s</p>' % z)
s = re.sub(r'(<li>.*?</li>)+', lambda m: '<ul>' + m.group(0) + '</ul>', ''.join(out)); print(s); print('Wohlgeformt:', parse(s) is not None)
PY
step "5. Links nach der Migration: relative Ziele ohne Seite (Modell)"
python3 - <<'PY'
from cf_lib import *
import re
ids = {r[0] for r in q('select id from pages')}
for t, b in q('select title,body from pages'):
    for h in re.findall(r'href="/pages/(\d+)"', b):
        print('%-26s Ziel %s %s' % (t, h, 'vorhanden' if int(h) in ids else 'FEHLT'))
PY
step "6. Lebenszyklus: Seiten nach Alter in Klassen"
python3 - <<'PY'
from cf_lib import *
for t, g in q('select title,geaendert from pages order by geaendert'):
    d = tage(g); k = 'aktuell' if d <= 90 else 'prüfen' if d <= 365 else 'archivieren'
    print('%-12s %s' % (k, t))
PY
step "7. Aufbewahrung: Seiten, die laut Regel 7 Jahre bleiben (Modell)"
python3 - <<'PY'
from cf_lib import *
print('Regel im Modell: Archivseiten älter als 7 Jahre dürfen gelöscht werden.')
print([t for t, g in q('select title,erstellt from pages where status="archived"') if tage(g) > 7 * 365] or 'keine Seite betroffen')
PY
step "8. Wellenplan: Spaces nach Größe in Migrationswellen"
python3 - <<'PY'
from cf_lib import *
for k, n in sorted(q('select space,count(*) from pages group by 1'), key=lambda r: r[1]): print('Welle %d: %-6s %d Seiten' % (1 if n <= 2 else 2, k, n))
PY
