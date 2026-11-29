#!/usr/bin/env bash
# Modul 9: Reporting, Dashboards und Service Reviews. Echte Auswertungen auf erfundenen Tickets (SQLite); es läuft kein Jira Service Management.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
step "1. SLA-Reporting: Erfüllung je Priorität (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db'); ziel = {'Highest': 240, 'High': 480, 'Medium': 1440, 'Low': 2880}
for p in ziel:
    n, ok = db.execute('select count(*), sum(loesung_min <= ?) from tickets where prio=? and loesung_min is not null', (ziel[p], p)).fetchone(); print('%-8s Ziel %4d Min: %d von %d erfüllt (%.0f %%)' % (p, ziel[p], ok, n, 100 * ok / n))
PY
step "2. Dashboards: Kennzahlen für eine Übersicht berechnen (echte Auswertung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db')
print('Offen/in Arbeit:', db.execute("select count(*) from tickets where status in ('Open','In Progress')").fetchone()[0]); print('Gelöst/geschlossen:', db.execute("select count(*) from tickets where status in ('Resolved','Closed')").fetchone()[0])
PY
step "3. Trend und Pareto: Kategorien nach Häufigkeit mit kumuliertem Anteil (echte Rechnung)"
python3 - <<'PY'
import sqlite3
r = sqlite3.connect('tickets.db').execute('select kategorie, count(*) from tickets group by 1 order by 2 desc, 1').fetchall(); g = sum(n for _, n in r); k = 0
for c, n in r: k += n; print('%-10s %2d  kumuliert %3.0f %%' % (c, n, 100 * k / g))
PY
step "4. CSAT und Erleben: Mittelwert und Verteilung (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db'); print('Ø CSAT %.2f aus %d Bewertungen' % db.execute('select avg(csat), count(csat) from tickets').fetchone()); print('Verteilung:', dict(db.execute('select csat, count(*) from tickets where csat is not null group by 1 order by 1').fetchall()))
PY
step "5. Operative Kennzahlen: mittlere Antwortzeit je Team (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
for t, a in sqlite3.connect('tickets.db').execute('select team, avg(antwort_min) from tickets group by 1 order by 1'): print('%-14s Ø erste Antwort %.0f Min' % (t, a))
PY
step "6. Service Reviews: Gesprächsvorlage aus Kennzahlen erzeugen (echter Text)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db'); n = db.execute('select count(*) from tickets').fetchone()[0]; csat = db.execute('select avg(csat) from tickets').fetchone()[0]
print('Review-Vorlage: %d Tickets im Zeitraum; Ø CSAT %.2f; Themen: Häufigste Kategorie prüfen, SLA-Verfehlungen besprechen.' % (n, csat))
PY
step "7. Datenqualität für Berichte: fehlende Werte zählen (echte Prüfung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db'); print('Gelöst ohne CSAT:', db.execute('select count(*) from tickets where loesung_min is not null and csat is null').fetchone()[0], '| Offen mit Lösungszeit:', db.execute("select count(*) from tickets where status in ('Open','In Progress') and loesung_min is not null").fetchone()[0])
PY
step "8. Erweiterte Analysen: Perzentil der Lösungszeit (echte Berechnung)"
python3 - <<'PY'
import sqlite3, statistics as s
v = [x[0] for x in sqlite3.connect('tickets.db').execute('select loesung_min from tickets where loesung_min is not null')]
q = s.quantiles(v, n=10); print('Median %.0f Min, 90. Perzentil %.0f Min (%d Werte)' % (s.median(v), q[8], len(v)))
PY
