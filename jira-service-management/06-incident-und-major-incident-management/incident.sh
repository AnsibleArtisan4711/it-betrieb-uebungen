#!/usr/bin/env bash
# Modul 6: Incident und Major Incident Management. Echte Auswertungen auf erfundenen Tickets; es läuft kein Jira Service Management.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
step "1. Incident-Workflow: erlaubte Statusübergänge als Tabelle prüfen (echte Prüfung)"
python3 - <<'PY'
erlaubt = {'Open': {'In Progress'}, 'In Progress': {'Resolved', 'Open'}, 'Resolved': {'Closed', 'In Progress'}, 'Closed': set()}
for a, b in [('Open', 'In Progress'), ('Open', 'Closed'), ('Resolved', 'Closed')]: print('%-12s -> %-12s %s' % (a, b, 'erlaubt' if b in erlaubt[a] else 'nicht erlaubt'))
PY
step "2. Priorisierung: Matrix aus Auswirkung und Dringlichkeit (echte Berechnung)"
python3 - <<'PY'
m = {('hoch', 'hoch'): 'Highest', ('hoch', 'mittel'): 'High', ('mittel', 'mittel'): 'Medium', ('niedrig', 'niedrig'): 'Low'}
for k, v in m.items(): print('Auswirkung %-7s Dringlichkeit %-7s -> %s' % (k + (v,)))
PY
step "3. Major Incident: Rollen und Aufgaben (Zuordnung)"
python3 - <<'PY'
for r, a in [('Incident Manager', 'koordiniert, entscheidet'), ('Technischer Leiter', 'führt die Analyse'), ('Kommunikation', 'informiert Betroffene'), ('Protokollant', 'hält die Zeitlinie fest')]: print('%-20s %s' % (r, a))
PY
step "4. Kommunikation: Status-Updates im festen Takt (Rechnung)"
python3 - <<'PY'
for p, t in [('Highest', 30), ('High', 60)]: print('%-8s Update alle %d Minuten -> %d Updates in 4 Stunden' % (p, t, 240 // t))
PY
step "5. Swarming: Beteiligte und Wartezeit (Modell)"
python3 - <<'PY'
print('Ohne Swarming: 3 Übergaben x 45 Min Wartezeit = %d Min; mit Swarming: gemeinsamer Kanal, Wartezeit 10 Min.' % (3 * 45))
PY
step "6. Monitoring-Ereignisse: doppelte Alarme zu einem Incident verdichten (echte Gruppierung)"
python3 - <<'PY'
import collections
e = [('db-01', 'CPU hoch')] * 5 + [('web-02', 'Antwort langsam')] * 2
for (h, t), n in collections.Counter(e).items(): print('%-7s %-16s %d Ereignisse -> 1 Incident' % (h, t, n))
PY
step "7. Post-Incident-Review: Zeitlinie und Maßnahmen (echte Dauerberechnung)"
python3 - <<'PY'
import datetime as d
z = [('09:00', 'Alarm'), ('09:12', 'Incident angelegt'), ('10:05', 'Ursache gefunden'), ('10:40', 'Behoben')]
t = [d.datetime.strptime(x[0], '%H:%M') for x in z]
print('Zeit bis Erkennung 12 Min; bis Behebung %d Min' % ((t[-1] - t[0]).seconds // 60)); [print(' ', a, b) for a, b in z]
PY
step "8. Known Errors: wiederkehrende Ursachen mit Workaround (echte Zählung)"
python3 - <<'PY'
import sqlite3
for k, n in sqlite3.connect('tickets.db').execute("select kategorie, count(*) from tickets where typ='Incident' group by 1 having count(*) >= 5 order by 2 desc, 1"): print('%-10s %2d Incidents -> Known Error mit Workaround anlegen' % (k, n))
PY
