#!/usr/bin/env bash
# Modul 1: Plattform und ITSM-Einordnung. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Plattform und Produkte: Anforderung dem Einsatzszenario zuordnen (Regelmodell)"
python3 - <<'PY'
for a, z in [('Störungen und Anfragen bearbeiten', 'ITSM'), ('Infrastruktur überwachen, Ereignisse bündeln', 'ITOM'), ('Personalanfragen mit Fallakten', 'Mitarbeiter-Workflows (ESM)'), ('Einmaliges Tool für Zeiterfassung', 'Spezialtool prüfen')]: print('%-45s -> %s' % (a, z))
PY
step "2. Grundbegriffe: Tabelle, Datensatz, Feld, sys_id (echt aus SQLite)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
print('Tabellen:', [r[0] for r in db.execute("select name from sqlite_master where type='table' order by 1")])
print('Felder von incident:', [r[1] for r in db.execute('pragma table_info(incident)')])
print('Datensätze incident:', db.execute('select count(*) from incident').fetchone()[0])
import uuid; print('sys_id-Muster (zufällig erzeugt, 32 Zeichen):', len(uuid.uuid4().hex))
PY
step "3. Service Value und Stakeholder: Nutzen, Kosten und Risiko verrechnen (Rechnung)"
python3 - <<'PY'
for n, nu, ko, ri in [('Self-Service-Portal', 120, 40, 20), ('Eigenentwicklung Sonderformular', 30, 50, 25)]: print('%-34s Nutzen %3d - Kosten %3d - Risiko %3d = %4d' % (n, nu, ko, ri, nu - ko - ri))
PY
step "4. Prozesslandkarte: Incidents nach Zustand und Kategorie zählen (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
for s, n in db.execute('select state, count(*) from incident group by state order by state'): print('%-12s %2d' % (s, n))
print('Kategorien:', dict(db.execute('select category, count(*) from incident group by category order by 1').fetchall()))
PY
step "5. Daten und Konfiguration: Änderungsvorschläge nach Upgrade-Fähigkeit bewerten (Regelmodell)"
python3 - <<'PY'
for a, w in [('Feld im Formular ausblenden (UI Policy)', 'Konfiguration, upgrade-sicher'), ('Skript direkt in Standard-Tabellenlogik ändern', 'Custom Code, Upgrade-Risiko'), ('Neue Auswahlliste anlegen', 'Konfiguration, upgrade-sicher')]: print('%-46s -> %s' % (a, w))
PY
step "6. Arbeitsweise und Rollen: Entscheidungspfad als Tabelle (RACI-Auszug)"
python3 - <<'PY'
for t, r, a in [('Neue Tabelle anlegen', 'Developer', 'Platform Owner'), ('Prozessregel ändern', 'Admin', 'Process Owner'), ('Upgrade freigeben', 'Platform Owner', 'Design Authority')]: print('%-24s R: %-15s A: %s' % (t, r, a))
PY
step "7. Terminologie-Standards: Namen von Tabellen und Feldern prüfen (echte Prüfung)"
python3 - <<'PY'
import re
for n in ['u_hr_fall', 'u_HR Fall', 'x_firma_app_task', 'Test1']: print('%-18s -> %s' % (n, 'ok' if re.fullmatch(r'(u|x_[a-z]+)_[a-z0-9_]{3,30}', n) else 'entspricht nicht dem Muster'))
PY
step "8. Anti-Patterns: Warnzeichen an Kennzahlen erkennen (echte Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
print('Incidents ohne Gruppe:', db.execute("select count(*) from incident where grp is null or grp=''").fetchone()[0])
print('Incidents mit Priorität 1:', db.execute('select count(*) from incident where prio=1').fetchone()[0], '(Verteilung prüfen: zu viele Prio 1 deuten auf unklare Regeln)')
print('Wiedereröffnete Incidents:', db.execute('select count(*) from incident where reopen=1').fetchone()[0])
PY
