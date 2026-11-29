#!/usr/bin/env bash
# Modul 3: Datenmodell, CMDB und Datenqualität. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Dictionary und Felder: Feldtypen und Auswahlwerte prüfen (echt aus SQLite)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
for r in db.execute('pragma table_info(cmdb_ci)'): print('%-14s %s' % (r[1], r[2]))
print('Auswahlwerte Status:', [r[0] for r in db.execute('select distinct status from cmdb_ci order by 1')])
PY
step "2. Beziehungen: Referenzen auf unbekannte Objekte finden (echte Prüfung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
namen = {r[0] for r in db.execute('select name from cmdb_ci')}
bad = [r for r in db.execute('select ci from incident group by ci') if r[0] not in namen]
anz = db.execute('select count(*) from incident where ci not in (select name from cmdb_ci)').fetchone()[0]
print('Unbekannte CI-Namen in Incidents:', sorted(b[0] for b in bad), '- betroffene Incidents:', anz)
PY
step "3. CMDB-Grundbegriffe: Klassen und Beziehungstypen zählen (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
print('Klassen:', dict(db.execute('select klasse, count(*) from cmdb_ci group by klasse order by 1').fetchall()))
print('Beziehungstypen:', dict(db.execute('select typ, count(*) from cmdb_rel group by typ order by 1').fetchall()))
PY
step "4. CMDB-Governance: Objekte ohne Besitzer und überfällige Prüfungen (echte Prüfung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
print('Ohne Besitzer:', [r[0] for r in db.execute('select name from cmdb_ci where besitzer is null order by 1')])
print('Prüfung älter als 180 Tage:', [r[0] for r in db.execute('select name from cmdb_ci where geprueft_tage > 180 order by 1')])
PY
step "5. Import und Reconciliation: Quelle gegen CMDB abgleichen (echt)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
quelle = {'srv-app01', 'srv-db01', 'srv-neu09', 'sw-core01'}
cmdb = {r[0] for r in db.execute("select name from cmdb_ci where status != 'Retired'")}
print('neu:', sorted(quelle - cmdb)); print('nicht mehr in Quelle:', sorted(cmdb - quelle))
PY
step "6. Datenqualität messen: Vollständigkeit und Aktualität (echte Rechnung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
n = db.execute('select count(*) from cmdb_ci').fetchone()[0]
v = db.execute('select count(*) from cmdb_ci where besitzer is not null').fetchone()[0]
a = db.execute('select count(*) from cmdb_ci where geprueft_tage <= 180').fetchone()[0]
print('Vollständigkeit (Besitzer): %d von %d = %.0f %%' % (v, n, 100 * v / n)); print('Aktualität (Prüfung <= 180 Tage): %d von %d = %.0f %%' % (a, n, 100 * a / n))
PY
step "7. Impact-Analyse: betroffene Objekte entlang der Beziehungen (echte Graphensuche)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
rel = db.execute('select eltern, kind from cmdb_rel').fetchall()
def betroffen(x):
    res, todo = set(), [x]
    while todo:
        k = todo.pop()
        for e, c in rel:
            if c == k and e not in res: res.add(e); todo.append(e)
    return sorted(res)
for x in ('srv-db01', 'sw-core01'): print('Fällt %s aus, betroffen: %s' % (x, betroffen(x)))
PY
step "8. Troubleshooting Daten: verwaiste Beziehungen finden (echte Prüfung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
namen = {r[0] for r in db.execute('select name from cmdb_ci')}
db.execute("insert into cmdb_rel values('app-alt','srv-weg','Runs on')")
print('Verwaiste Beziehungen:', [r for r in db.execute('select eltern, kind from cmdb_rel') if r[0] not in namen or r[1] not in namen])
PY
