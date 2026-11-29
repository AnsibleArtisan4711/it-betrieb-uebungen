#!/usr/bin/env bash
# Modul 7: Problem-, Change- und Release-Workflows. Modelle mit erfundenen Daten; es läuft kein Jira Service Management.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
step "1. Problem-Workflow: Incidents zu Problemen bündeln (echte Gruppierung auf erfundenen Tickets)"
python3 - <<'PY'
import sqlite3
for k, n in sqlite3.connect('tickets.db').execute("select kategorie, count(*) from tickets where typ='Incident' group by 1 order by 2 desc, 1 limit 2"): print('Kategorie %-9s %2d Incidents -> Problem-Ticket zur Ursachenanalyse' % (k, n))
PY
step "2. Change Enablement: Änderungsarten nach Risiko (Zuordnung)"
python3 - <<'PY'
for a, w in [('Passwort-Reset-Vorlage ändern', 'Standard-Change (vorab genehmigt)'), ('Firewall-Regel ändern', 'Normal-Change (Bewertung nötig)'), ('Dienst ausgefallen, Korrektur sofort', 'Emergency-Change')]: print('%-40s %s' % (a, w))
PY
step "3. Genehmigungen und CAB: Quorum und Entscheidung (echte Auszählung)"
python3 - <<'PY'
v = {'Netzwerk': 'ja', 'Sicherheit': 'ja', 'Betrieb': 'nein'}; ja = sum(x == 'ja' for x in v.values())
print('Stimmen:', v, '-> %d von %d ja: %s' % (ja, len(v), 'genehmigt (Mehrheit)' if ja * 2 > len(v) else 'abgelehnt'))
PY
step "4. Änderungskalender: Konflikte zwischen Änderungen finden (echte Überlappungsprüfung)"
python3 - <<'PY'
a = [('CHG-1', '2026-12-01 20:00', '2026-12-01 22:00', 'Mail'), ('CHG-2', '2026-12-01 21:00', '2026-12-01 23:00', 'Mail'), ('CHG-3', '2026-12-02 20:00', '2026-12-02 21:00', 'Web')]
for i, x in enumerate(a):
    for y in a[i + 1:]:
        if x[3] == y[3] and x[1] < y[2] and y[1] < x[2]: print('Konflikt:', x[0], 'und', y[0], 'betreffen beide', x[3], 'im selben Zeitfenster')
PY
step "5. Release und Deployment: Abhängigkeiten zu einer Reihenfolge ordnen (echte Sortierung)"
python3 - <<'PY'
dep = {'Anwendung': ['Datenbank'], 'Datenbank': [], 'Webserver': ['Anwendung']}; o = []
def b(n):
    for d in dep[n]: b(d)
    if n not in o: o.append(n)
for n in dep: b(n)
print('Deployment-Reihenfolge:', ' -> '.join(o))
PY
step "6. Risikoanalyse: Punkte aus Auswirkung, Wahrscheinlichkeit und Rückfall (Rechnung)"
python3 - <<'PY'
for n, a, w, rueck in [('Firewall-Regel', 4, 2, True), ('DB-Update', 5, 3, False)]:
    p = a * w + (0 if rueck else 5); print('%-15s Punkte %2d -> %s' % (n, p, 'CAB nötig' if p > 10 else 'Teamleitung genügt'))
PY
step "7. Emergency Changes: nachträgliche Genehmigung mit Frist (echte Datumsprüfung)"
python3 - <<'PY'
import datetime as d
e = d.date(2026, 11, 20); fr = e + d.timedelta(days=3)
print('Notänderung am', e, '- nachträgliche Freigabe bis', fr, '->', 'ÜBERFÄLLIG' if d.date(2026, 11, 29) > fr else 'offen')
PY
step "8. Reporting: Erfolgsquote und Notfalländerungen (Rechnung)"
python3 - <<'PY'
g, e, n = 48, 6, 4
print('Änderungen %d, davon fehlgeschlagen %d (%.1f %%), Notfalländerungen %d (%.1f %%)' % (g, e, 100 * e / g, n, 100 * n / g))
PY
