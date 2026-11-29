"""Erzeugt eine SQLite-Datei sn.db mit erfundenen Incidents und CMDB-Objekten für die Übungsreihe ServiceNow.
Die Daten sind frei erfunden und deterministisch (fester Zufallsstartwert). Es ist KEIN Export aus ServiceNow."""
import sqlite3, random, os
r = random.Random(34)
if os.path.exists('sn.db'): os.remove('sn.db')
db = sqlite3.connect('sn.db')
db.execute('create table incident(number text primary key, prio int, state text, grp text, category text, ci text, kanal text, reopen int, loesung_min int, antwort_min int)')
db.execute('create table cmdb_ci(name text primary key, klasse text, besitzer text, status text, umgebung text, geprueft_tage int)')
db.execute('create table cmdb_rel(eltern text, kind text, typ text)')
grps = ['Service Desk', 'Netzwerk', 'Anwendungen', 'Datenbank']
kats = ['Zugang', 'Netzwerk', 'Software', 'Hardware', 'Datenbank']
for i in range(1, 61):
    p = r.choice([1, 2, 2, 3, 3, 3, 4]); st = r.choice(['New', 'In Progress', 'Resolved', 'Resolved', 'Closed'])
    loes = None if st in ('New', 'In Progress') else r.randint(20, 2400)
    db.execute('insert into incident values(?,?,?,?,?,?,?,?,?,?)', ('INC%04d' % (1000 + i), p, st, r.choice(grps), r.choice(kats), r.choice(['srv-app01', 'srv-app02', 'srv-db01', 'sw-core01', 'app-shop', 'app-mail', 'app-shop', 'srv-gone']), r.choice(['Portal', 'Telefon', 'E-Mail', 'Monitoring']), r.choice([0, 0, 0, 1]), loes, r.randint(3, 180)))
cis = [('srv-app01', 'Server', 'anna', 'Installed', 'Prod', 20), ('srv-app02', 'Server', None, 'Installed', 'Prod', 400), ('srv-db01', 'Datenbank', 'ben', 'Installed', 'Prod', 35),
       ('lap-0007', 'Laptop', 'clara', 'In Use', 'Prod', 90), ('sw-core01', 'Switch', 'dora', 'Installed', 'Prod', 15),
       ('srv-test01', 'Server', 'anna', 'Retired', 'Test', 700), ('app-shop', 'Anwendung', 'ben', 'Installed', 'Prod', 60), ('app-mail', 'Anwendung', None, 'Installed', 'Prod', 500)]
for c in cis: db.execute('insert into cmdb_ci values(?,?,?,?,?,?)', c)
for e, k, t in [('app-shop', 'srv-app01', 'Runs on'), ('srv-app01', 'srv-db01', 'Depends on'), ('srv-app01', 'sw-core01', 'Connected by'), ('app-mail', 'srv-app02', 'Runs on'), ('srv-app02', 'sw-core01', 'Connected by')]:
    db.execute('insert into cmdb_rel values(?,?,?)', (e, k, t))
db.commit()
