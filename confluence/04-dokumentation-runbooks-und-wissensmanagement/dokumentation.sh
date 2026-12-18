#!/usr/bin/env bash
# Modul 4: Dokumentation, Runbooks und Wissensmanagement. Modelle mit einem erfundenen Wiki; es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Runbooks finden: Seiten mit dem Label runbook"
python3 - <<'PY'
from cf_lib import *
for t, in q('select p.title from pages p join labels l on l.page=p.id where l.label="runbook" order by p.id'): print(t)
PY
step "2. Runbook-Pflichtteile prüfen (Muster: Vorgehen, Zertifikat/Prüfung)"
python3 - <<'PY'
from cf_lib import *
for pid, t in q('select p.id,p.title from pages p join labels l on l.page=p.id where l.label="runbook" order by 1'):
    b = q('select body from pages where id=?', pid)[0][0]
    print('%-36s Liste: %s  Hinweis-Makro: %s' % (t, '<li>' in b, 'structured-macro' in b))
PY
step "3. Veraltete Runbooks: nicht geändert seit mehr als 180 Tage"
python3 - <<'PY'
from cf_lib import *
for t, g in q('select p.title,p.geaendert from pages p join labels l on l.page=p.id where l.label="runbook"'):
    d = tage(g); print('%-36s %4d Tage  %s' % (t, d, 'VERALTET' if d > 180 else 'ok'))
PY
step "4. Wissensartikel (KB): Aufrufe und Alter der Artikel"
python3 - <<'PY'
from cf_lib import *
for t, a, g in q('select title,ansichten,geaendert from pages where space="KB" and status="current" order by ansichten desc'): print('%-30s %4d Aufrufe, geändert vor %d Tagen' % (t, a, tage(g)))
PY
step "5. Doppelte Themen: ähnliche Titel erkennen (difflib)"
python3 - <<'PY'
from cf_lib import *
import difflib
t = [r[0] for r in q('select title from pages order by id')]
for i, a in enumerate(t):
    for b in t[i + 1:]:
        r = difflib.SequenceMatcher(None, a, b).ratio()
        if r > 0.75: print('%.2f  %s  <>  %s' % (r, a, b))
PY
step "6. Verantwortliche: Seiten ohne aktiven Autor"
python3 - <<'PY'
from cf_lib import *
inaktiv = {r[0] for r in q('select name from users where aktiv=0')}
print([t for t, a in q('select title,autor from pages') if a in inaktiv] or 'keine')
print('Autoren der älteren Seiten:', sorted({r[0] for r in q('select autor from pages where geaendert<"2025-12-18"')}))
PY
step "7. Checklisten: offene Aufgaben in Seiten zählen"
python3 - <<'PY'
from cf_lib import *
for t, b in q('select title,body from pages where body like "%task-status%"'): print(t, 'offene Aufgaben:', b.count('incomplete'))
PY
step "8. Prüfplan: Review-Termine nach Alter vorschlagen"
python3 - <<'PY'
from cf_lib import *
for t, g in q('select title,geaendert from pages where status="current" order by geaendert limit 5'):
    d = tage(g); print('%-36s %s' % (t, 'Review sofort' if d > 365 else 'Review in 90 Tagen' if d > 180 else 'Review in 180 Tagen'))
PY
