#!/usr/bin/env bash
# Modul 8: Administration, Governance und Betriebsmodell. Modelle mit einem erfundenen Wiki; es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Space-Eigentümer: Spaces ohne aktiven Eigentümer"
python3 - <<'PY'
from cf_lib import *
inaktiv = {r[0] for r in q('select name from users where aktiv=0')}
for k, n, o in q('select key,name,owner from spaces'): print('%-6s Eigentümer %-6s %s' % (k, o, 'INAKTIV' if o in inaktiv else 'ok'))
PY
step "2. Lizenznutzung: aktive Nutzer und Anmeldung in 30 Tagen"
python3 - <<'PY'
from cf_lib import *
akt = [n for n, g, a, l in q('select * from users') if a and tage(l) <= 30]
print('aktive Konten:', q('select count(*) from users where aktiv=1')[0][0], '| angemeldet in 30 Tagen:', len(akt))
print('Konten ohne Anmeldung in 30 Tagen:', [n for n, g, a, l in q('select * from users') if a and tage(l) > 30])
PY
step "3. Governance-Regeln: Namensschema für Space-Schlüssel (Großbuchstaben)"
python3 - <<'PY'
from cf_lib import *
import re
for k, in q('select key from spaces'): print('%-6s %s' % (k, 'ok' if re.fullmatch(r'[A-Z]{2,5}', k) else 'weicht ab'))
PY
step "4. Gruppen statt Einzelnutzer: Rechte an Personen finden"
python3 - <<'PY'
from cf_lib import *
print([(s, p, o) for s, p, o in q('select * from perms') if p in {r[0] for r in q('select name from users')}])
PY
step "5. Betriebsmodell: Aufgaben und Zuständigkeit (RACI als Tabelle)"
python3 - <<'PY'
from cf_lib import *
for a, r, rest in [('Space anlegen', 'Admin', 'Anfrage Team'), ('Seiten pflegen', 'Team', 'Redaktion prüft'), ('Berechtigungen ändern', 'Admin', 'Eigentümer genehmigt')]: print('%-24s verantwortlich %-6s %s' % (a, r, rest))
PY
step "6. Änderungsmanagement: Konfigurationsänderungen mit Datum als Protokoll (Modell)"
python3 - <<'PY'
from cf_lib import *
log = [('2026-12-01', 'cem', 'Space ALT archiviert'), ('2026-12-10', 'cem', 'Gruppe leser angelegt')]
for d, w, a in log: print(d, w, a)
PY
step "7. Hygiene: persönliche Spaces und deren Größe"
python3 - <<'PY'
from cf_lib import *
for k, n in q('select s.key,(select count(*) from pages where space=s.key) from spaces s where typ="persönlich"'): print(k, n, 'Seiten')
PY
step "8. Verwaltungs-Bericht: Spaces mit Seiten, Aufrufen und letzter Änderung"
python3 - <<'PY'
from cf_lib import *
for k, n, a, g in q('select space,count(*),sum(ansichten),max(geaendert) from pages group by space order by 1'): print('%-6s %2d Seiten %5d Aufrufe zuletzt %s' % (k, n, a, g))
PY
