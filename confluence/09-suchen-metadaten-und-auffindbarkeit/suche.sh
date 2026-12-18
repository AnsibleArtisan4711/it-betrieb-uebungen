#!/usr/bin/env bash
# Modul 9: Suchen, Metadaten und Auffindbarkeit. Modelle mit einem erfundenen Wiki (SQLite FTS5 falls vorhanden); es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Volltextsuche als Modell: Stichwort in Titel und Text"
python3 - <<'PY'
from cf_lib import *
def suche(w): return [t for t, in q('select title from pages where status="current" and (title like ? or body like ?)', '%' + w + '%', '%' + w + '%')]
print('VPN:', suche('VPN')); print('Passwort:', suche('Passwort'))
PY
step "2. Labels: Häufigkeit (Metadaten)"
python3 - <<'PY'
from cf_lib import *
for l, n in q('select label,count(*) from labels group by 1 order by 2 desc,1'): print('%-12s %d' % (l, n))
PY
step "3. Seiten ohne Label: schlechte Auffindbarkeit"
python3 - <<'PY'
from cf_lib import *
print([t for t, in q('select title from pages where id not in (select page from labels) and status="current" order by id')])
PY
step "4. Ähnliche Labels vereinheitlichen (Schreibweisen)"
python3 - <<'PY'
from cf_lib import *
import difflib
ls = [r[0] for r in q('select distinct label from labels')]
print([(a, b) for i, a in enumerate(ls) for b in ls[i + 1:] if difflib.SequenceMatcher(None, a, b).ratio() > 0.7] or 'keine ähnlichen Labels')
PY
step "5. Rangfolge: Treffer nach Häufigkeit des Suchworts (einfaches Modell)"
python3 - <<'PY'
from cf_lib import *
w = 'Passwort'
for t, b in sorted(q('select title,body from pages where status="current"'), key=lambda r: -(r[0] + r[1]).count(w))[:3]: print((t + b).count(w), t)
PY
step "6. Volltext mit SQLite FTS5 (echte Suchtechnik, nicht Confluence)"
python3 - <<'PY'
from cf_lib import *
try:
    db.execute('create virtual table f using fts5(titel, text)')
    for t, b in q('select title,body from pages'): db.execute('insert into f values(?,?)', (t, ''.join(parse(b).itertext())))
    print(q('select titel from f where f match "VPN"'))
except Exception as e: print('FTS5 nicht verfügbar:', e)
PY
step "7. Veraltete Treffer ausblenden: Archiv und Entwürfe"
python3 - <<'PY'
from cf_lib import *
for st, in q('select distinct status from pages order by 1'): print('%-9s %d Seiten' % (st, q('select count(*) from pages where status=?', st)[0][0]))
print('Die Suche sollte current bevorzugen; archivierte Seiten nur bei Bedarf.')
PY
step "8. CQL (Atlassian-Abfragesprache) als Text: Muster und Prüfung per Muster"
python3 - <<'PY'
from cf_lib import *
import re
for c in ['space = IT AND label = runbook', 'type = page AND lastModified < "2025-01-01"', 'label = ']: print('%-45s %s' % (c, 'wohlgeformt (nur Muster)' if re.fullmatch(r'(\w+ [=<>]+ ([\w"\-]+)( AND )?)+', c) else 'unvollständig'))
print('Das Muster prüft nur die Form; CQL wurde gegen kein Confluence ausgeführt.')
PY
