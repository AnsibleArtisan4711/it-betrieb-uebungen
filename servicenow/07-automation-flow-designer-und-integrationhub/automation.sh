#!/usr/bin/env bash
# Modul 7: Automation: Flow Designer und IntegrationHub. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Flow-Grundlagen: Auslöser, Bedingung, Aktion als Funktion (Modell)"
python3 - <<'PY'
def flow(i):
    if i['prio'] == 1 and i['grp'] == 'Service Desk': return ['Gruppe auf Netzwerk setzen', 'Teamleitung benachrichtigen']
    return []
for i in [dict(prio=1, grp='Service Desk'), dict(prio=4, grp='Service Desk')]: print(i, '->', flow(i) or 'keine Aktion')
PY
step "2. Fehlerbehandlung: Wiederholungen mit Wartezeit (echte Rechnung)"
python3 - <<'PY'
versuche = 0
for w in (1, 2, 4):
    versuche += 1; print('Versuch %d fehlgeschlagen, warte %d s' % (versuche, w))
print('nach 3 Versuchen: in Fehlerliste (Dead-letter) ablegen')
PY
step "3. IntegrationHub-Konzepte: Datenfelder zwischen Schritten durchreichen (Modell)"
python3 - <<'PY'
schritt1 = {'ticket': 'INC1001', 'status': 'New'}
schritt2 = {'text': 'Neues Ticket %s mit Status %s' % (schritt1['ticket'], schritt1['status'])}
print(schritt2)
PY
step "4. Orchestrierung: Reihenfolge von Aktionen nach Abhängigkeiten (echte Sortierung)"
python3 - <<'PY'
import graphlib
g = {'Backup': set(), 'Update': {'Backup'}, 'Neustart': {'Update'}, 'Test': {'Neustart'}}
print(' -> '.join(graphlib.TopologicalSorter(g).static_order()))
PY
step "5. Ereignisgesteuerte Automation: Dubletten erkennen (echte Deduplikation)"
python3 - <<'PY'
ev = [('db-01', 'CPU'), ('db-01', 'CPU'), ('web-01', 'Antwort'), ('db-01', 'CPU')]
print(len(ev), 'Ereignisse ->', len(set(ev)), 'Aufträge', sorted(set(ev)))
PY
step "6. Sicherheit: Zugangsdaten nicht im Klartext ablegen (echte Mustersuche)"
python3 - <<'PY'
import re
flows = {'flow_a': 'url=https://x.example, token=abc123', 'flow_b': 'url=https://x.example, credential=Verbindung1'}
for n, t in sorted(flows.items()): print('%-8s %s' % (n, 'KLARTEXT-GEHEIMNIS' if re.search(r'(token|password)=', t) else 'ok'))
PY
step "7. Testing von Flows: Testfälle mit erwartetem Ergebnis (echte Prüfung)"
python3 - <<'PY'
def flow(i): return 'eskalieren' if i['prio'] == 1 else 'nichts'
for i, soll in [(dict(prio=1), 'eskalieren'), (dict(prio=3), 'nichts'), (dict(prio=1), 'nichts')]: print(i, 'soll', soll, 'ist', flow(i), '->', 'ok' if flow(i) == soll else 'FEHLER')
PY
step "8. Fehlerbehebung: Prüfreihenfolge, wenn ein Flow nicht läuft (Programm)"
python3 - <<'PY'
def p(f):
    for n, ok in [('Flow aktiv', f['aktiv']), ('Auslösebedingung erfüllt', f['bed']), ('Konto hat Rechte', f['recht']), ('Kein Timeout', f['tmo'])]:
        if not ok: return 'Ursache: ' + n + ' nicht erfüllt'
    return 'keine Ursache'
print(p(dict(aktiv=True, bed=True, recht=False, tmo=True)))
PY
