#!/usr/bin/env bash
# Modul 2: Instance, Architektur und Deployment. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Instance-Typen: Umgebungen, Maskierung und Gates (Tabelle)"
python3 - <<'PY'
for u, z, m in [('Dev', 'Entwickeln', 'Testdaten'), ('Test', 'Prüfen', 'maskiert'), ('UAT', 'Abnahme', 'maskiert'), ('Prod', 'Betrieb', 'echt')]: print('%-5s %-12s Daten: %s' % (u, z, m))
print('Promotion nur, wenn Gate erfüllt: Test bestanden und Freigabe vorhanden')
PY
step "2. Architektur: Komponenten und Platzierung des MID Servers (Zuordnung)"
python3 - <<'PY'
for k, a in [('Application Node', 'führt die Anwendung aus'), ('Datenbank', 'speichert Datensätze'), ('Search', 'Volltextsuche'), ('MID Server', 'im eigenen Netz, ruft nach außen zur Instanz (Modellannahme)')]: print('%-16s %s' % (k, a))
PY
step "3. Identity: Anmeldearten vergleichen (Regelmodell)"
python3 - <<'PY'
for b, w in [('Mitarbeiter', 'SSO mit MFA über Identity Provider'), ('Externer Dienstleister', 'SSO mit MFA, befristetes Konto'), ('Integrationskonto', 'kein interaktives Login, eigenes Konto mit Minimalrechten')]: print('%-24s %s' % (b, w))
PY
step "4. Konfigurationsmanagement: Update Sets auf Abhängigkeiten prüfen (echte Mengenprüfung)"
python3 - <<'PY'
sets = {'US-Formular': {'Tabelle X'}, 'US-Tabelle': set(), 'US-Regel': {'Tabelle X', 'Skript Y'}}
vorhanden = {'US-Tabelle': {'Tabelle X'}}
for n in sorted(sets):
    fehlt = sorted(sets[n] - vorhanden.get(n, set()))
    print('%-12s fehlt: %s' % (n, fehlt if fehlt else '-'))
PY
step "5. Release und Patch: Wartungsfenster und Kommunikation (Rechnung)"
python3 - <<'PY'
from datetime import date, timedelta
w = date(2027, 1, 16)
for t, n in [('Ankündigung', 14), ('Erinnerung', 3)]: print('%-12s am %s (%d Tage vorher)' % (t, w - timedelta(days=n), n))
print('Wartungsfenster am', w, '- Ausweichtermin', w + timedelta(days=7))
PY
step "6. Skalierung und Performance: Abfragen nach Kosten ordnen (Rechnung)"
python3 - <<'PY'
for n, g, e in [('Liste mit Filter auf indiziertem Feld', 'Index nutzbar', 'schnell'), ('Liste mit Textsuche im Beschreibungsfeld', 'Index nicht nutzbar', 'langsam'), ('Skript, das je Datensatz abfragt (N+1)', '5000 Einzelabfragen', 'langsam')]:
    print('%-44s %-22s %s' % (n, g, e))
PY
step "7. Logging und Diagnose: Fehlerzeilen aus einem Protokoll zählen (echte Auswertung)"
python3 - <<'PY'
log = ['2026-11-20 09:00 INFO job ok', '2026-11-20 09:05 ERROR mid nicht erreichbar', '2026-11-20 09:10 ERROR rest 401', '2026-11-20 09:15 INFO job ok']
from collections import Counter
c = Counter(z.split()[2] for z in log); print(dict(sorted(c.items())))
print('Fehlerzeilen:', [z for z in log if ' ERROR ' in z])
PY
step "8. Betriebsrunbooks: Health Check mit Soll und Ist (echte Prüfung)"
python3 - <<'PY'
for n, soll, ist in [('Fehlgeschlagene Jobs', 0, 2), ('MID Server verbunden', 1, 1), ('Backup jünger als 24 h', 1, 1)]: print('%-24s Soll %d Ist %d -> %s' % (n, soll, ist, 'ok' if ist == soll else 'ABWEICHUNG'))
PY
