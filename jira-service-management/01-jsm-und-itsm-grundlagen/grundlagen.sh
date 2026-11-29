#!/usr/bin/env bash
# Modul 1: JSM und ITSM Grundlagen. Modelle mit erfundenen Tickets (SQLite, Python); es läuft kein Jira Service Management.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
step "1. Positionierung: Anforderungen dem passenden Werkzeug zuordnen (Regelmodell)"
python3 - <<'PY'
for a, w in [('Kunden melden Störungen über ein Portal', 'Service-Management-Projekt'), ('Entwickler planen einen Sprint', 'Software-Projekt'), ('Personalabteilung bearbeitet Anfragen', 'Service-Projekt (HR-Vorlage)'), ('Interne Aufgabenliste ohne Kunden', 'Business-Projekt')]: print('%-42s -> %s' % (a, w))
PY
step "2. Grundbegriffe: Tickets nach Typ zählen und Incident, Request, Problem, Change abgrenzen (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db')
for t, n in db.execute('select typ, count(*) from tickets group by typ order by typ'): print('%-16s %2d' % (t, n))
PY
step "3. Bausteine: Portal, Queue, SLA und Automation in einer Kette (Beschreibung des Datenflusses)"
echo "Kunde -> Portal (Request Type) -> Ticket -> Queue (Filter) -> SLA-Uhr -> Automation (Regel) -> Bearbeitung -> Lösung -> CSAT"
step "4. Service Value: Erwartungen an Ergebnisse messen (echte Rechnung: Anteil gelöst, mittlere Lösungszeit)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db')
n, g = db.execute("select count(*), sum(loesung_min is not null) from tickets").fetchone(); m = db.execute('select avg(loesung_min) from tickets where loesung_min is not null').fetchone()[0]
print('Tickets %d, gelöst %d (%.0f %%), mittlere Lösungszeit %.0f Minuten (%.1f Stunden)' % (n, g, 100 * g / n, m, m / 60))
PY
step "5. Datenmodell: Issue-Typen, Status und Felder als Schema anzeigen (echt aus SQLite)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db')
print('Spalten:', ', '.join(r[1] for r in db.execute('pragma table_info(tickets)')))
print('Status:', [r[0] for r in db.execute('select distinct status from tickets order by 1')])
PY
step "6. Cloud-Grundlagen: Abgrenzung der Verantwortung zwischen Anbieter und Kunde (Zuordnung)"
python3 - <<'PY'
for a, w in [('Betrieb der Plattform und Updates', 'Anbieter'), ('Konfiguration von Projekten, Rollen, Workflows', 'Kunde'), ('Benutzer und Gruppen verwalten', 'Kunde'), ('Zugriff und Datenklassifizierung', 'Kunde')]: print('%-48s %s (Modellannahme, nicht geprüft)' % (a, w))
PY
step "7. Terminologie: Namensstandard für Request Types und Queues prüfen (echte Prüfung)"
python3 - <<'PY'
import re
for n in ['Zugang beantragen', 'zugang', 'VPN-Problem melden', 'neu 2']: print('%-22s -> %s' % (n, 'ok' if re.fullmatch(r'[A-ZÄÖÜ][\wäöüß\- ]{5,40}', n) else 'entspricht nicht dem Muster (Großschreibung, 6 bis 41 Zeichen)'))
PY
step "8. Anti-Patterns: typische Fehler an Kennzahlen erkennen (echte Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db')
print('Tickets ohne Team-Zuordnung:', db.execute("select count(*) from tickets where team is null").fetchone()[0])
print('Incidents mit Priorität Low:', db.execute("select count(*) from tickets where typ='Incident' and prio='Low'").fetchone()[0], '(prüfen, ob Priorität zur Auswirkung passt)')
PY
