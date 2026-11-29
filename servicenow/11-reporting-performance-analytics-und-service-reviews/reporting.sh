#!/usr/bin/env bash
# Modul 11: Reporting, Performance Analytics und Service Reviews. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Report Builder: Kennzahl sauber definieren (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
print('Definition: Incidents je Zustand, Zeitraum alle Daten, nur Prio 1-3')
for s, n in db.execute('select state, count(*) from incident where prio <= 3 group by state order by state'): print('%-12s %2d' % (s, n))
PY
step "2. Dashboards: Kennzahlen für Betrieb und Management (echte Auswertung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
print('Offen:', db.execute("select count(*) from incident where state in ('New','In Progress')").fetchone()[0], '| Gelöst:', db.execute("select count(*) from incident where state in ('Resolved','Closed')").fetchone()[0])
PY
step "3. Performance Analytics: Trend je Woche und Veränderung zur Vorwoche (echte Rechnung auf erfundenen Zahlen)"
python3 - <<'PY'
serie = [('KW 44', 14), ('KW 45', 17), ('KW 46', 12), ('KW 47', 9)]
for i, (k, v) in enumerate(serie): print('%-6s %2d %s' % (k, v, '' if i == 0 else '(%+d zur Vorwoche)' % (v - serie[i - 1][1])))
PY
step "4. Operative Kennzahlen: mittlere Lösungszeit und Wiedereröffnungen (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
print('Ø Lösungszeit: %.0f Min' % db.execute('select avg(loesung_min) from incident where loesung_min is not null').fetchone()[0])
print('Wiedereröffnet: %d von %d' % (db.execute('select sum(reopen) from incident').fetchone()[0], db.execute('select count(*) from incident').fetchone()[0]))
PY
step "5. SLA-Reporting: Erfüllung je Gruppe (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
for g, n, e in db.execute('select grp, count(*), sum(loesung_min <= 1440) from incident where loesung_min is not null group by grp order by grp'): print('%-14s %2d gelöst, %2d innerhalb 1440 Min (%.0f %%)' % (g, n, e, 100 * e / n))
PY
step "6. Service Reviews: Entscheidungsprotokoll mit Verantwortlichen (Vorlage)"
python3 - <<'PY'
for n, m, w, f in [(1, 'Artikel für VPN schreiben', 'anna', '2026-12-10'), (2, 'Eskalationsstufe 2 anpassen', 'ben', '2026-12-17')]: print('%d. %-30s Verantwortlich %-5s bis %s' % (n, m, w, f))
PY
step "7. Datenqualität für Berichte: Pflichtfelder zählen (echte Prüfung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
print('Incidents ohne Kategorie:', db.execute("select count(*) from incident where category is null or category=''").fetchone()[0])
print('Gelöst ohne Lösungszeit:', db.execute("select count(*) from incident where state in ('Resolved','Closed') and loesung_min is null").fetchone()[0])
PY
step "8. Storytelling: Median und 90. Perzentil statt Mittelwert (echte Berechnung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
import statistics
w = sorted(r[0] for r in db.execute('select loesung_min from incident where loesung_min is not null'))
print('Median %d Min, 90. Perzentil %d Min (%d Werte), Mittelwert %.0f Min' % (statistics.median(w), w[int(0.9 * (len(w) - 1))], len(w), statistics.mean(w)))
PY
