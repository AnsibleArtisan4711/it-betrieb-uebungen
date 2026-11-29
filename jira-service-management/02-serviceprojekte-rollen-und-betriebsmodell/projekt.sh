#!/usr/bin/env bash
# Modul 2: Serviceprojekte, Rollen und Betriebsmodell. Modelle mit erfundenen Daten; es läuft kein Jira Service Management.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
step "1. Projekt anlegen: Konfigurationsdokument auf Pflichtangaben prüfen (echte Prüfung eines JSON-Dokuments)"
cat > projekt.json <<'J'
{"name": "IT Service Desk", "key": "SD", "vorlage": "IT-Service", "kanal": ["Portal", "E-Mail"], "lead": null}
J
python3 - <<'PY'
import json
p = json.load(open('projekt.json'))
for k in ['name', 'key', 'vorlage', 'kanal', 'lead']: print('%-8s %s' % (k, 'ok' if p.get(k) else 'FEHLT'))
PY
step "2. Rollenmodell: Agent, Kunde, Administrator - Aufgaben je Rolle (Zuordnung)"
python3 - <<'PY'
r = {'Kunde': ['Anfrage stellen', 'eigene Anfragen sehen'], 'Agent': ['Anfragen bearbeiten', 'Queues sehen'], 'Administrator': ['Workflow ändern', 'Berechtigungen ändern']}
for k, v in r.items(): print('%-14s %s' % (k, ', '.join(v)))
PY
step "3. Berechtigungen: Rollen-Rechte-Matrix gegen Least Privilege prüfen (echte Mengenprüfung)"
python3 - <<'PY'
n = {'Agent': {'bearbeiten', 'kommentieren'}, 'Administrator': {'konfigurieren'}}; v = {'Agent': {'bearbeiten', 'kommentieren', 'löschen'}, 'Administrator': {'konfigurieren'}}
for k in n: print('%-14s zu viel: %s' % (k, sorted(v[k] - n[k]) or '-'))
PY
step "4. Benachrichtigungen und E-Mail-Kanal: Ereignis nach Empfänger und Schwere filtern (Modell)"
python3 - <<'PY'
for e, who in [('Ticket erstellt', 'Kunde, Team'), ('Kommentar intern', 'nur Agents'), ('SLA verletzt', 'Teamleitung')]: print('%-18s -> %s' % (e, who))
PY
step "5. Branding und Portalstruktur: Gruppen und Anzahl Request Types (echte Zählung)"
python3 - <<'PY'
g = {'Zugang': ['Konto', 'VPN'], 'Hardware': ['Laptop', 'Drucker', 'Monitor'], 'Software': ['Installation']}
for k, v in g.items(): print('%-9s %d Request Types %s' % (k, len(v), '-> Gruppe sinnvoll' if len(v) >= 2 else '-> mit anderer Gruppe zusammenlegen'))
PY
step "6. Schemata: wiederverwendete Schemata zwischen Projekten und Änderungswirkung (Modell)"
python3 - <<'PY'
s = {'Berechtigungsschema A': ['SD', 'HR'], 'Workflowschema B': ['SD']}
for n, p in s.items(): print('%-24s genutzt von %s -> Änderung wirkt auf %d Projekt(e)' % (n, p, len(p)))
PY
step "7. Operating Model: Zuständigkeiten Eigentümer, Teamleitung, Administration (RACI-Auszug)"
python3 - <<'PY'
for a, r in [('Workflow ändern', 'Administration R, Service-Owner A'), ('SLA festlegen', 'Service-Owner R/A, Teamleitung C'), ('Queue pflegen', 'Teamleitung R/A')]: print('%-18s %s' % (a, r))
PY
step "8. Fehlersuche Setup: Kunde sieht Request Type nicht - Prüfreihenfolge (Programm)"
python3 - <<'PY'
def pruefe(f):
    for n, ok in [('Request Type veröffentlicht', f['pub']), ('Portalgruppe zugewiesen', f['gruppe']), ('Kunde im Projekt oder offenes Portal', f['kunde']), ('Berechtigung erstellen', f['perm'])]:
        if not ok: return 'Ursache: ' + n + ' nicht erfüllt'
    return 'keine Ursache'
for f in [dict(pub=True, gruppe=False, kunde=True, perm=True), dict(pub=True, gruppe=True, kunde=False, perm=True)]: print(f, '->', pruefe(f))
PY
