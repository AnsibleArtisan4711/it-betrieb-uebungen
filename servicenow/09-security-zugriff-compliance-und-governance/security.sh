#!/usr/bin/env bash
# Modul 9: Security, Zugriff, Compliance und Governance. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Rollen und Gruppen: Gruppen gegen Soll-Rollen prüfen (echte Mengenprüfung)"
python3 - <<'PY'
soll = {'itil': {'itil'}, 'admin': {'admin'}}; ist = {'itil': {'itil', 'admin'}, 'admin': {'admin'}}
for g in sorted(soll): print('%-6s zu viel: %s' % (g, sorted(ist[g] - soll[g]) or '-'))
PY
step "2. ACLs: Zugriff nach Rolle und Bedingung entscheiden (echtes Modell)"
python3 - <<'PY'
def acl(rolle, tab, op, besitzer=None, user=None):
    if rolle == 'admin': return True
    if rolle == 'itil' and tab == 'incident' and op in ('read', 'write'): return True
    if rolle == 'user' and op == 'read' and besitzer == user: return True
    return False
for a in [('itil', 'incident', 'write'), ('user', 'incident', 'read', 'anna', 'anna'), ('user', 'incident', 'read', 'ben', 'anna'), ('itil', 'cmdb_ci', 'delete')]: print(a, '->', 'erlaubt' if acl(*a) else 'verweigert')
PY
step "3. Datenschutz: Felder mit Personenbezug erkennen (echte Mustersuche)"
python3 - <<'PY'
import re
for t in ['Bitte Zugang für anna@lab.example', 'Drucker im 2. Stock defekt', 'Rückruf unter +49 30 1234567']: print('%-40s -> %s' % (t, 'enthält Personenbezug' if re.search(r'@|\+\d{2} ', t) else 'kein Muster'))
PY
step "4. Audit: Änderungen je Person auswerten (echte Auswertung)"
python3 - <<'PY'
log = ['2026-11-20 anna rolle admin vergeben', '2026-11-21 ben Feld geändert', '2026-11-21 anna ACL geändert']
from collections import Counter
print(dict(sorted(Counter(z.split()[1] for z in log).items())))
print('Rollenänderungen:', [z for z in log if 'rolle' in z])
PY
step "5. Secure Configuration: Einstellungen gegen Soll (echte Prüfung)"
python3 - <<'PY'
for n, soll, ist in [('MFA für Admins', 'an', 'an'), ('Gast-Zugriff', 'aus', 'an'), ('Passwortlänge', '14', '8')]: print('%-16s Soll %-3s Ist %-3s -> %s' % (n, soll, ist, 'ok' if soll == ist else 'ABWEICHUNG'))
PY
step "6. Governance-Standards: Namensmuster für Katalogeinträge (echte Prüfung)"
python3 - <<'PY'
import re
for n in ['Zugang Finanzsystem', 'neu2', 'Standard Software']: print('%-22s -> %s' % (n, 'ok' if re.fullmatch(r'[A-Z][A-Za-z ]{5,40}', n) else 'entspricht nicht dem Muster'))
PY
step "7. Funktionstrennung: Entwickeln und Freigeben durch dieselbe Person (echte Prüfung)"
python3 - <<'PY'
for ch, ent, fre in [('CHG1', 'anna', 'ben'), ('CHG2', 'clara', 'clara')]: print('%s Entwickler %-6s Freigeber %-6s -> %s' % (ch, ent, fre, 'ok' if ent != fre else 'VERSTOSS'))
PY
step "8. Sicherheitsvorfall: Sofortmaßnahmen in Reihenfolge (Liste)"
python3 - <<'PY'
for n, m in enumerate(['Betroffene Konten sperren', 'Zugangsdaten widerrufen', 'Protokolle sichern', 'Rollen prüfen', 'Betroffene informieren (nach Vorgabe)'], 1): print('%d. %s' % (n, m))
PY
