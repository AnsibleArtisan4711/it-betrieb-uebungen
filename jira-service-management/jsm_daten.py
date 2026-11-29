"""Erzeugt eine SQLite-Datei tickets.db mit erfundenen Tickets für die Übungsreihe Jira Service Management.
Die Daten sind frei erfunden und deterministisch (fester Zufallsstartwert). Es ist KEIN Export aus Jira."""
import sqlite3, random, os
r = random.Random(33)
if os.path.exists('tickets.db'): os.remove('tickets.db')
db = sqlite3.connect('tickets.db')
db.execute('create table tickets(key text primary key, typ text, prio text, status text, team text, org text, kategorie text, antwort_min int, loesung_min int, csat int)')
typen = ['Incident'] * 4 + ['Service request'] * 4 + ['Problem', 'Change']
prios = ['Highest', 'High', 'Medium', 'Medium', 'Low']
teams = ['Service Desk', 'Netzwerk', 'Anwendungen']
orgs = ['Muster AG', 'Beispiel GmbH', 'Test KG']
kats = ['Zugang', 'Drucker', 'VPN', 'Software', 'Hardware']
for i in range(1, 61):
    typ = r.choice(typen); prio = r.choice(prios)
    st = r.choice(['Open', 'In Progress', 'Resolved', 'Resolved', 'Closed'])
    antwort = r.randint(5, 240); loes = None if st in ('Open', 'In Progress') else r.randint(30, 3000)
    csat = r.randint(1, 5) if loes else None
    db.execute('insert into tickets values(?,?,?,?,?,?,?,?,?,?)', ('SD-%d' % i, typ, prio, st, r.choice(teams), r.choice(orgs), r.choice(kats), antwort, loes, csat))
db.commit()
