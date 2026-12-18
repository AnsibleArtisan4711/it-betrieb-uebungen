#!/usr/bin/env bash
# Modul 5: Berechtigungen, Security und Datenschutz. Modelle mit einem erfundenen Wiki; es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Space-Berechtigungen als Matrix (Gruppe gegen Space)"
python3 - <<'PY'
from cf_lib import *
rows = q('select space,principal,operation from perms order by 1,2,3')
for sp, pr, op in rows: print('%-5s %-10s %s' % (sp, pr, op))
PY
step "2. Wirksame Rechte: darf Nutzer X im Space Y bearbeiten? (Modell)"
python3 - <<'PY'
from cf_lib import *
def darf(user, space, op):
    g = q('select gruppe from users where name=?', user)[0][0]
    return bool(q('select 1 from perms where space=? and principal in (?,?) and operation=?', space, g, user, op))
for u in ['anna', 'dora', 'cem']: print('%-5s bearbeitet IT: %s, KB: %s' % (u, darf(u, 'IT', 'edit'), darf(u, 'KB', 'edit')))
PY
step "3. Seitenbeschränkungen: Seiten mit Einschränkungen und ihre Ausnahmen"
python3 - <<'PY'
from cf_lib import *
for p, t, op, pr in q('select r.page,p.title,r.operation,r.principal from restr r join pages p on p.id=r.page order by 1,2'): print('%-34s %-5s nur %s' % (t, op, pr))
PY
step "4. Anonymer Zugriff: welche Spaces sind öffentlich lesbar?"
python3 - <<'PY'
from cf_lib import *
print('öffentlich lesbar:', [r[0] for r in q('select space from perms where principal="anonym" and operation="view"')])
print('Prüfen: enthält KB Seiten mit Label vertraulich?', bool(q('select 1 from labels l join pages p on p.id=l.page where p.space="KB" and l.label="vertraulich"')))
PY
step "5. Least Privilege: Admin-Rechte und inaktive Konten"
python3 - <<'PY'
from cf_lib import *
print('Admins:', [r[0] for r in q('select name from users where gruppe="admins"')])
print('Inaktive Konten mit Gruppe:', q('select name,gruppe from users where aktiv=0'))
print('Anmeldung vor über 90 Tagen:', [n for n, g, a, l in q('select * from users') if tage(l) > 90])
PY
step "6. Vertrauliche Inhalte: Label vertraulich gegen Beschränkung prüfen"
python3 - <<'PY'
from cf_lib import *
for pid, t in q('select p.id,p.title from pages p join labels l on l.page=p.id where l.label="vertraulich"'):
    print('%-30s Beschränkung vorhanden: %s' % (t, bool(q('select 1 from restr where page=?', pid))))
PY
step "7. Datenschutz: personenbezogene Daten im Text suchen (einfache Muster)"
python3 - <<'PY'
from cf_lib import *
import re
for pid, t, b in q('select id,title,body from pages order by id'):
    m = re.findall(r'[\w.]+@[\w.]+', b)
    if m: print('%-30s E-Mail-Adressen: %s' % (t, m))
PY
step "8. Audit-Modell: Änderungen mit Autor und Datum aufzählen"
python3 - <<'PY'
from cf_lib import *
for t, a, g in q('select title,autor,geaendert from pages order by geaendert desc limit 5'): print('%s  %-8s %s' % (g, a, t))
print('Das echte Audit-Protokoll von Confluence wurde nicht geprüft; hier steht nur die Spalte geaendert.')
PY
