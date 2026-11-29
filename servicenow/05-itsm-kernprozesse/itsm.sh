#!/usr/bin/env bash
# Modul 5: ITSM-Kernprozesse. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Incident Management: Priorität aus Auswirkung und Dringlichkeit (echte Berechnung)"
python3 - <<'PY'
m = {(1, 1): 1, (1, 2): 2, (2, 1): 2, (2, 2): 3, (2, 3): 4, (3, 3): 5}
for k, v in sorted(m.items()): print('Auswirkung %d, Dringlichkeit %d -> Priorität %d' % (k[0], k[1], v))
PY
step "2. Major Incident: Zeitlinie und Dauer (echte Rechnung)"
python3 - <<'PY'
from datetime import datetime as D
e = [('09:00', 'Alarm'), ('09:10', 'Major Incident ausgerufen'), ('10:30', 'Workaround'), ('12:00', 'Behoben')]
f = lambda s: D.strptime(s, '%H:%M')
print('Bis Ausruf: %d Min, bis Workaround: %d Min, bis Behebung: %d Min' % tuple((f(x) - f('09:00')).seconds // 60 for x in ('09:10', '10:30', '12:00')))
PY
step "3. Service Requests: Anfrage in Aufgaben zerlegen (Modell)"
python3 - <<'PY'
for t in ['Genehmigung Vorgesetzter', 'Konto anlegen', 'Zugang einrichten', 'Bestätigung an Kunde']: print(' -', t)
PY
step "4. Problem Management: wiederkehrende Kategorien und Known Errors (echte Zählung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
for k, n in db.execute('select category, count(*) from incident group by category having count(*) >= 10 order by 2 desc, 1'): print('%-10s %2d Incidents -> Problem-Datensatz prüfen' % (k, n))
PY
step "5. Change Enablement: Änderungsart und Genehmigung (Regelmodell)"
python3 - <<'PY'
for n, a, g in [('Passwort-Vorlage ändern', 'Standard', 'vorab genehmigt'), ('Firewall-Regel ändern', 'Normal', 'Bewertung und CAB'), ('Ausfall, Korrektur sofort', 'Emergency', 'verkürzte Genehmigung, nachträgliche Prüfung')]: print('%-28s %-10s %s' % (n, a, g))
PY
step "6. SLA und OLA: Fristen gegen Ziele (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
ziel = {1: 60, 2: 240, 3: 1440, 4: 2880}
for p in (1, 2, 3, 4):
    n, e = db.execute('select count(*), sum(loesung_min <= ?) from incident where prio=? and loesung_min is not null', (ziel[p], p)).fetchone()
    print('Prio %d Ziel %4d Min: %2d von %2d erfüllt' % (p, ziel[p], e, n))
PY
step "7. Eskalation und Swarming: Wartezeit mit und ohne gemeinsame Bearbeitung (Rechnung)"
python3 - <<'PY'
print('Ohne Swarming: 4 Übergaben x 30 Min =', 4 * 30, 'Min'); print('Mit Swarming: gemeinsamer Kanal, 15 Min')
PY
step "8. Operational Controls: Definition of Done für Incidents prüfen (echte Prüfung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
n = db.execute("select count(*) from incident where state in ('Resolved','Closed') and loesung_min is null").fetchone()[0]
print('Gelöst oder geschlossen ohne Lösungszeit:', n)
print('Wiedereröffnet:', db.execute('select count(*) from incident where reopen=1').fetchone()[0], 'von', db.execute('select count(*) from incident').fetchone()[0])
PY
