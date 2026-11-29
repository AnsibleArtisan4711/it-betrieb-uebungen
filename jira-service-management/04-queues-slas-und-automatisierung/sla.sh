#!/usr/bin/env bash
# Modul 4: Queues, SLAs und Automatisierung. Echte Rechnungen auf erfundenen Tickets (SQLite); JQL steht nur als Text, es läuft kein Jira.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
step "1. Queues: Filterlogik als SQL (JQL-Text nur zur Anschauung, nicht ausgeführt)"
echo 'JQL (nicht ausgeführt): project = SD AND status in (Open, "In Progress") AND priority in (Highest, High) ORDER BY priority DESC'
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db')
print('Treffer der Queue:', db.execute("select count(*) from tickets where status in ('Open','In Progress') and prio in ('Highest','High')").fetchone()[0])
PY
step "2. SLA-Grundlagen: Zeit bis zur ersten Antwort gegen Ziel (echte Auswertung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db'); ziel = {'Highest': 30, 'High': 60, 'Medium': 120, 'Low': 240}
n = v = 0
for p, a in db.execute('select prio, antwort_min from tickets'):
    n += 1; v += a > ziel[p]
print('Erste-Antwort-Ziele verfehlt: %d von %d (%.0f %%)' % (v, n, 100 * v / n))
PY
step "3. SLA für Requests und Incidents: unterschiedliche Ziele und Erfüllung (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db'); ziel = {'Incident': 480, 'Service request': 1440}
for t, z in ziel.items():
    g = db.execute('select count(*), sum(loesung_min <= ?) from tickets where typ=? and loesung_min is not null', (z, t)).fetchone()
    print('%-16s Ziel %4d Min, erfüllt %d von %d (%.0f %%)' % (t, z, g[1], g[0], 100 * g[1] / g[0]))
PY
step "4. Automation Rules: Regel Auslöser, Bedingung, Aktion als Funktion (Modell)"
python3 - <<'PY'
def regel(t):
    if t['prio'] == 'Highest' and t['team'] == 'Service Desk': return 'Team auf Netzwerk setzen und Teamleitung benachrichtigen'
    return 'keine Aktion'
for t in [dict(prio='Highest', team='Service Desk'), dict(prio='Low', team='Service Desk')]: print(t, '->', regel(t))
PY
step "5. Eskalationen: Stufen nach Zeit ohne Reaktion (Rechnung)"
python3 - <<'PY'
for m in (20, 50, 130): print('%3d Min ohne Antwort -> %s' % (m, 'keine Eskalation' if m < 30 else ('Stufe 1: Agent erinnern' if m < 60 else ('Stufe 2: Teamleitung' if m < 120 else 'Stufe 3: Service-Owner'))))
PY
step "6. Vorlagen und Makros: Textbausteine mit Platzhaltern füllen (echte Ersetzung)"
python3 - <<'PY'
v = 'Hallo {name}, Ihre Anfrage {key} wurde bearbeitet. Bitte bestätigen Sie die Lösung.'
print(v.format(name='Anna', key='SD-7'))
PY
step "7. Quality Gates: Lösung nur mit Pflichtangaben abschließen (Prüfung)"
python3 - <<'PY'
for t in [dict(key='SD-1', loesung='Neu gestartet', ursache='Dienst hing'), dict(key='SD-2', loesung='', ursache='Dienst hing')]: print(t['key'], '->', 'abschließbar' if t['loesung'] and t['ursache'] else 'gesperrt: Lösungstext fehlt')
PY
step "8. Fehlerbehebung: SLA-Uhr läuft nicht - Prüfreihenfolge (Programm)"
python3 - <<'PY'
def p(f):
    for n, ok in [('Ticket hat passenden Request Type', f['rt']), ('Startbedingung erfüllt', f['start']), ('Kalender zugewiesen', f['kal']), ('Pausenstatus nicht aktiv', f['pause'])]:
        if not ok: return 'Ursache: ' + n + ' nicht erfüllt'
    return 'keine Ursache'
print(p(dict(rt=True, start=True, kal=False, pause=True)))
PY
