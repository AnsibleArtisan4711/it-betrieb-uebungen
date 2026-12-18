#!/usr/bin/env bash
# Modul 7: Jira-Integration und Atlassian-Ökosystem. Modelle mit einem erfundenen Wiki; es läuft kein Jira und kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Verknüpfungen Seite zu Vorgang (Tabelle jira)"
python3 - <<'PY'
from cf_lib import *
for t, i in q('select p.title,j.issue from jira j join pages p on p.id=j.page order by 1,2'): print('%-34s %s' % (t, i))
PY
step "2. Seiten mit den meisten Vorgängen"
python3 - <<'PY'
from cf_lib import *
for t, n in q('select p.title,count(*) from jira j join pages p on p.id=j.page group by 1 order by 2 desc'): print('%-34s %d' % (t, n))
PY
step "3. Vorgangsschlüssel aus Text erkennen (Regulärer Ausdruck)"
python3 - <<'PY'
from cf_lib import *
import re
txt = 'Siehe OPS-101 und HELP-12, aber nicht ops-5 oder 123-ABC.'
print(re.findall(r'\b[A-Z][A-Z0-9]+-\d+\b', txt))
PY
step "4. Wissen zu Vorgängen: Vorgänge ohne Seite (Modell)"
python3 - <<'PY'
from cf_lib import *
vorg = ['OPS-101', 'OPS-117', 'OPS-88', 'OPS-5', 'OPS-200', 'HELP-12', 'HELP-30']
doku = {r[0] for r in q('select issue from jira')}
print('ohne Dokumentation:', [v for v in vorg if v not in doku])
PY
step "5. Seiten ohne Vorgang: Runbooks, die nirgends verlinkt sind"
python3 - <<'PY'
from cf_lib import *
print([t for t, in q('select p.title from pages p join labels l on l.page=p.id where l.label="runbook" and p.id not in (select page from jira)')])
PY
step "6. Projekt-Präfixe zählen (OPS, HELP)"
python3 - <<'PY'
from cf_lib import *
from collections import Counter
print(Counter(i.split('-')[0] for i, in q('select issue from jira')))
PY
step "7. Wissensartikel in einer Servicedesk-Antwort: Treffer nach Stichwort (Modell)"
python3 - <<'PY'
from cf_lib import *
def suche(w): return [t for t, in q('select title from pages where space="KB" and status="current" and title like ?', '%' + w + '%')]
print('Stichwort Passwort:', suche('Passwort')); print('Stichwort Drucker:', suche('Drucker'))
PY
step "8. Ökosystem: Verbindungen als Tabelle (Fachwissen, nicht geprüft)"
python3 - <<'PY'
from cf_lib import *
for a, b in [('Confluence -> Jira', 'Seiten verlinken Vorgänge'), ('Jira -> Confluence', 'Vorgänge verlinken Seiten'), ('JSM -> Confluence', 'Wissensdatenbank (Kurs N33, Modul 5)')]: print('%-22s %s' % (a, b))
print('Namen und Einrichtung der echten Verbindungen nicht geprüft; in der Atlassian-Dokumentation nachlesen.')
PY
