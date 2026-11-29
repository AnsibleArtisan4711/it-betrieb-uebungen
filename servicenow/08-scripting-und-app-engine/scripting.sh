#!/usr/bin/env bash
# Modul 8: Scripting und App Engine. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Business Rules: Reihenfolge Before, After, Async (Modell einer Ereigniskette)"
python3 - <<'PY'
ablauf = ['Before: Pflichtfeld prüfen', 'Speichern', 'After: Zugehörige Datensätze aktualisieren', 'Async: E-Mail senden']
for n, z in enumerate(ablauf, 1): print(n, z)
PY
step "2. Script Includes: wiederverwendbare Funktion mit klarer Schnittstelle (echte Funktion in Python als Modell)"
python3 - <<'PY'
def ist_ueberfaellig(minuten, ziel):
    """Wiederverwendbare Prüfung; in ServiceNow stünde das als Script Include (JavaScript, hier nicht ausgeführt)."""
    return minuten > ziel
print(ist_ueberfaellig(500, 480), ist_ueberfaellig(100, 480))
PY
step "3. Glide API: Abfragen sicher und ohne Abfrage je Datensatz (echter Vergleich)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('sn.db')
import time
t = time.perf_counter()
nr = [r[0] for r in db.execute('select number from incident')]
n1 = 0
for x in nr: n1 += db.execute('select count(*) from incident where number=?', (x,)).fetchone()[0]
a = time.perf_counter() - t
n2 = db.execute('select count(*) from incident').fetchone()[0]
print('N+1: %d Abfragen, einmal gezählt: 1 Abfrage, gleiches Ergebnis: %s' % (len(nr) + 1, n1 == n2))
PY
step "4. Client Scripts: Validierung bei Änderung eines Feldes (Modell)"
python3 - <<'PY'
def on_change(f, neu):
    if f == 'prio' and neu == 1: return 'Hinweis: Auswirkung ist Pflicht'
    return 'keine Meldung'
for n in (1, 3): print('prio ->', n, ':', on_change('prio', n))
PY
step "5. UI Actions und Policies: Schaltfläche nur für berechtigte Zustände (echte Auswahl)"
python3 - <<'PY'
for z in ('New', 'In Progress', 'Resolved', 'Closed'): print('%-12s Schaltfläche „Lösen“: %s' % (z, 'sichtbar' if z in ('New', 'In Progress') else 'verborgen'))
PY
step "6. Scoped Apps: Namensraum und Tabellenpräfix prüfen (echte Prüfung)"
python3 - <<'PY'
for t in ['x_firma_hr_fall', 'u_fall', 'x_firma_hr_aufgabe', 'incident']: print('%-20s -> %s' % (t, 'im App-Namensraum' if t.startswith('x_firma_hr_') else 'außerhalb'))
PY
step "7. Source Control: Branch und Review als Regeln (Modell)"
python3 - <<'PY'
for z in ['Branch feature/sla anlegen', 'Änderung committen', 'Review durch zweite Person', 'Zusammenführen und Promotion']: print(' -', z)
PY
step "8. Testing und Code Quality: Testfälle und Abdeckung (echte Rechnung)"
python3 - <<'PY'
tests = [('Pflichtfeld', True), ('Priorität 1', True), ('Vertretung', False)]
ok = sum(1 for _, b in tests if b)
print('Tests bestanden: %d von %d (%.0f %%)' % (ok, len(tests), 100 * ok / len(tests)))
PY
