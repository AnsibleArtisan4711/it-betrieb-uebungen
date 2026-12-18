# Erzeugt wiki.db: ein erfundenes Wiki "Muster GmbH" (fester Zufallsstartwert). Kein Confluence.
import sqlite3, random, os
random.seed(41)
if os.path.exists('wiki.db'): os.remove('wiki.db')
db = sqlite3.connect('wiki.db')
db.executescript('''
create table spaces(key text primary key, name text, typ text, owner text);
create table pages(id integer primary key, space text, parent integer, title text, status text, autor text, erstellt text, geaendert text, ansichten integer, body text);
create table labels(page integer, label text);
create table perms(space text, principal text, operation text);
create table restr(page integer, operation text, principal text);
create table jira(page integer, issue text);
create table users(name text primary key, gruppe text, aktiv integer, letzte_anmeldung text);
''')
users=[('anna','editoren',1,'2026-12-10'),('ben','editoren',1,'2026-12-12'),('cem','admins',1,'2026-12-15'),('dora','leser',1,'2026-11-02'),
('emil','editoren',1,'2026-12-01'),('fritz','leser',0,'2026-03-14'),('gerda','editoren',1,'2026-12-16'),('hans','leser',1,'2026-10-20')]
db.executemany('insert into users values(?,?,?,?)',users)
spaces=[('IT','IT-Betrieb','team','cem'),('HR','Personal','team','dora'),('KB','Wissensdatenbank','team','anna'),('PUB','Öffentliche Hilfe','team','cem'),('~anna','Annas Notizen','persönlich','anna'),('ALT','Archiv 2019','team','fritz')]
db.executemany('insert into spaces values(?,?,?,?)',spaces)
# (id, space, parent, title, status, autor, erstellt, geaendert, ansichten, body)
P=[
(1,'IT',None,'IT-Betrieb Startseite','current','cem','2025-01-10','2026-12-01',420,'<p>Willkommen im IT-Betrieb.</p>'),
(2,'IT',1,'Runbooks','current','cem','2025-01-12','2026-11-20',310,'<p>Übersicht der Runbooks.</p>'),
(3,'IT',2,'Runbook VPN-Störung','current','anna','2025-02-03','2026-12-05',280,'<ac:structured-macro ac:name="info"><ac:rich-text-body><p>Vorgehen bei VPN-Störung.</p></ac:rich-text-body></ac:structured-macro><ol><li>Konto prüfen</li><li>Zertifikat prüfen</li></ol>'),
(4,'IT',2,'Runbook Backup-Wiederherstellung','current','ben','2025-02-20','2025-03-01',95,'<p>Siehe <a href="https://alt.example/backup">alte Anleitung</a>.</p><p>TODO: Schritte ergänzen</p>'),
(5,'IT',2,'Runbook Druckerstörung','draft','emil','2026-11-30','2026-11-30',3,'<p>Entwurf.</p>'),
(6,'IT',1,'Betriebshandbuch','current','gerda','2025-03-15','2026-10-02',150,'<h1>Betriebshandbuch</h1><p>Rufbereitschaft, Eskalation.</p>'),
(7,'IT',1,'Meeting-Notizen 2026-11','current','anna','2026-11-05','2026-11-05',22,'<p>Beschlüsse.</p>'),
(8,'IT',1,'Meeting-Notizen 2026-12','current','anna','2026-12-03','2026-12-03',12,'<p>Beschlüsse.</p>'),
(9,'HR',None,'Personal Startseite','current','dora','2025-01-15','2026-09-01',200,'<p>Personal.</p>'),
(10,'HR',9,'Onboarding-Checkliste','current','dora','2025-04-01','2026-12-08',340,'<ac:task-list><ac:task><ac:task-status>incomplete</ac:task-status><ac:task-body>Konto anlegen</ac:task-body></ac:task></ac:task-list>'),
(11,'HR',9,'Gehaltsbänder (vertraulich)','current','dora','2025-05-05','2026-06-01',18,'<p>Vertraulich.</p>'),
(12,'KB',None,'Wissensdatenbank Startseite','current','anna','2025-01-20','2026-12-02',510,'<p>Artikel.</p>'),
(13,'KB',12,'Passwort zurücksetzen','current','anna','2025-06-10','2026-12-11',890,'<ol><li>Portal öffnen</li><li>Passwort zurücksetzen wählen</li></ol>'),
(14,'KB',12,'WLAN einrichten','current','gerda','2025-06-12','2026-07-14',640,'<p>WLAN Anleitung.</p>'),
(15,'KB',12,'Drucker installieren','current','emil','2025-07-01','2025-07-01',410,'<p>Treiber installieren.</p><p><a href="/pages/99">Link</a></p>'),
(16,'KB',12,'Passwort zurücksetzen (alt)','archived','ben','2024-02-01','2024-02-01',12,'<p>Veraltet.</p>'),
(17,'PUB',None,'Öffentliche Hilfe Startseite','current','cem','2025-08-01','2026-11-01',1200,'<p>Hilfe.</p>'),
(18,'PUB',17,'Kontakt','current','cem','2025-08-02','2025-08-02',950,'<p>help@lab.example</p>'),
(19,'~anna',None,'Notizen','current','anna','2026-01-05','2026-12-10',40,'<p>Privat.</p>'),
(20,'ALT',None,'Archiv Startseite','current','fritz','2019-03-01','2019-03-01',2,'<p>Alt.</p>'),
(21,'ALT',20,'Projekt Phoenix','current','fritz','2019-03-05','2019-04-01',1,'<p>Altprojekt.</p>'),
]
db.executemany('insert into pages values(?,?,?,?,?,?,?,?,?,?)',P)
L={3:['runbook','vpn','incident'],4:['runbook','backup'],6:['handbuch'],10:['onboarding','checkliste'],13:['howto','passwort'],14:['howto','wlan'],15:['howto'],11:['vertraulich'],18:['kontakt'],7:['meeting'],8:['meeting']}
for p,ls in L.items():
    for l in ls: db.execute('insert into labels values(?,?)',(p,l))
perms=[('IT','editoren','view'),('IT','editoren','edit'),('IT','admins','admin'),('IT','leser','view'),('HR','editoren','view'),('HR','admins','admin'),('KB','editoren','edit'),('KB','editoren','view'),('KB','leser','view'),('KB','anonym','view'),('PUB','anonym','view'),('PUB','admins','admin'),('ALT','fritz','admin')]
db.executemany('insert into perms values(?,?,?)',perms)
db.executemany('insert into restr values(?,?,?)',[(11,'view','dora'),(11,'edit','dora'),(3,'edit','anna')])
db.executemany('insert into jira values(?,?)',[(3,'OPS-101'),(3,'OPS-117'),(4,'OPS-88'),(6,'OPS-5'),(13,'HELP-12')])
db.commit()
