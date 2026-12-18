#!/usr/bin/env bash
# Modul 6: Zusammenarbeit, Reviews und Freigabeprozesse. Modelle mit einem erfundenen Wiki; es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Seitenzustand als Zustandsautomat: erlaubte Übergänge"
python3 - <<'PY'
from cf_lib import *
Ü = {'draft': ['in_review'], 'in_review': ['draft', 'approved'], 'approved': ['archived'], 'archived': []}
for a, bs in Ü.items(): print('%-10s -> %s' % (a, bs or 'Ende'))
def ok(a, b): return b in Ü[a]
print('draft -> approved:', ok('draft', 'approved'), '| in_review -> approved:', ok('in_review', 'approved'))
PY
step "2. Vier-Augen-Prinzip: Autor und Freigeber müssen verschieden sein"
python3 - <<'PY'
from cf_lib import *
for t, a, f in [('Runbook VPN', 'anna', 'ben'), ('Runbook Backup', 'ben', 'ben'), ('Betriebshandbuch', 'gerda', 'cem')]: print('%-18s Autor %-6s Freigeber %-6s %s' % (t, a, f, 'ok' if a != f else 'VERLETZT'))
PY
step "3. Review-Fristen: überfällige Reviews finden"
python3 - <<'PY'
from cf_lib import *
for t, g in q('select title,geaendert from pages where status="draft"'): print('%-30s Entwurf seit %d Tagen: %s' % (t, tage(g), 'ÜBERFÄLLIG' if tage(g) > 14 else 'in der Frist'))
print('Frist im Modell: 14 Tage')
PY
step "4. Kommentare und Erwähnungen zählen (Modell mit Beispieldaten)"
python3 - <<'PY'
from cf_lib import *
k = [('Runbook VPN-Störung', 'ben', '@anna bitte prüfen'), ('Runbook VPN-Störung', 'anna', 'erledigt'), ('Betriebshandbuch', 'cem', '@gerda Rufnummer ergänzen')]
from collections import Counter
print(Counter(t for t, a, x in k)); print('Erwähnungen:', [x.split()[0] for t, a, x in k if x.startswith('@')])
PY
step "5. Aufgaben aus Seiten: offene Aufgaben je Verantwortlichem (Modell)"
python3 - <<'PY'
from cf_lib import *
a = [('Konto anlegen', 'dora'), ('Zertifikat prüfen', 'anna'), ('Notiz schreiben', 'anna')]
from collections import Counter
print(Counter(w for t, w in a))
PY
step "6. Benachrichtigungen: wer wird bei Änderung informiert? (Beobachter-Modell)"
python3 - <<'PY'
from cf_lib import *
beob = {'Runbook VPN-Störung': ['ben', 'cem'], 'Betriebshandbuch': ['anna']}
for t, w in beob.items(): print('%-24s -> %s' % (t, ', '.join(w)))
PY
step "7. Änderungsprotokoll: nur die Seiten der letzten 14 Tage"
python3 - <<'PY'
from cf_lib import *
for t, a, g in q('select title,autor,geaendert from pages order by geaendert desc'):
    if tage(g) <= 14: print('%s  %-6s %s' % (g, a, t))
PY
step "8. Freigabe-Bericht: Seiten nach Status und Alter"
python3 - <<'PY'
from cf_lib import *
for st, n, m in q('select status,count(*),min(geaendert) from pages group by status'): print('%-10s %2d Seiten, älteste Änderung %s' % (st, n, m))
PY
