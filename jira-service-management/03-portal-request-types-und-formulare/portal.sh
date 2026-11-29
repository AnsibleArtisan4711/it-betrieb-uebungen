#!/usr/bin/env bash
# Modul 3: Portal, Request Types und Formulare. Modelle mit erfundenen Daten; es läuft kein Jira Service Management.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
step "1. Portal-UX: Anzahl Klicks bis zur Anfrage je Pfad (Rechnung)"
python3 - <<'PY'
for p, k in [('Suche nach Stichwort', 2), ('Gruppe -> Request Type', 3), ('Alles auf einer Seite (40 Typen)', 1)]: print('%-34s %d Klicks %s' % (p, k, '-> aber unübersichtlich' if k == 1 else ''))
PY
step "2. Request Types: Kategorien mit Ticketzahl auswerten (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
for k, n in sqlite3.connect('tickets.db').execute("select kategorie, count(*) from tickets where typ='Service request' group by 1 order by 2 desc, 1"): print('%-10s %2d Anfragen' % (k, n))
PY
step "3. Felder und Validierung: Eingaben gegen Regeln prüfen (echte Prüfung)"
python3 - <<'PY'
import re
regeln = {'E-Mail': r'[^@\s]+@[^@\s]+\.[a-z]{2,}', 'Telefon': r'\+?\d[\d \-/]{6,}', 'Inventarnummer': r'INV-\d{5}'}
for f, w in [('E-Mail', 'anna@lab.example'), ('E-Mail', 'anna@'), ('Inventarnummer', 'INV-12345'), ('Inventarnummer', '12345')]: print('%-15s %-18s -> %s' % (f, w, 'gültig' if re.fullmatch(regeln[f], w) else 'ungültig'))
PY
step "4. Forms: Pflichtfelder und bedingte Felder (Modell)"
python3 - <<'PY'
def felder(a):
    f = ['Beschreibung']
    if a == 'Hardware': f += ['Inventarnummer', 'Standort']
    if a == 'Zugang': f += ['Vorgesetzter']
    return f
for a in ['Hardware', 'Zugang', 'Sonstiges']: print('%-10s -> %s' % (a, felder(a)))
PY
step "5. Organisationen und Kunden: Tickets je Organisation (echte SQL-Abfrage)"
python3 - <<'PY'
import sqlite3
for o, n in sqlite3.connect('tickets.db').execute('select org, count(*) from tickets group by 1 order by 1'): print('%-14s %2d Tickets' % (o, n))
PY
step "6. Genehmigungen: Genehmiger und Ablauf bei Ablehnung (Modell)"
python3 - <<'PY'
for a, g in [('Zugang zu Finanzsystem', 'Vorgesetzter + Datenverantwortlicher'), ('Standard-Software', 'Teamleitung'), ('Passwort-Reset', 'keine Genehmigung')]: print('%-26s -> %s' % (a, g))
print('Ablehnung: Status „Declined“, Kunde wird informiert (Modell).')
PY
step "7. Anhänge und personenbezogene Daten: Dateiendung und Größe prüfen (echte Prüfung)"
python3 - <<'PY'
erlaubt = {'.png', '.pdf', '.txt', '.log'}; grenze = 10
for n, mb in [('screenshot.png', 2), ('daten.exe', 1), ('log.txt', 25)]:
    import os; e = os.path.splitext(n)[1]
    print('%-16s %3d MB -> %s' % (n, mb, 'ok' if e in erlaubt and mb <= grenze else 'ABGELEHNT (' + ('Endung' if e not in erlaubt else 'Größe') + ')'))
PY
step "8. Portal-Analytics: Abbrüche und häufigste Anfragen (Rechnung)"
python3 - <<'PY'
b = {'Portal geöffnet': 1000, 'Request Type gewählt': 640, 'Formular abgeschickt': 480}
v = list(b.items())
for (a, x), (c, y) in zip(v, v[1:]): print('%-22s -> %-22s %3.0f %% bleiben' % (a, c, 100 * y / x))
PY
