#!/usr/bin/env bash
# Modul 5: Wissensmanagement mit Confluence. Modelle mit erfundenen Artikeln; es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
cat > artikel.csv <<'C'
id,titel,status,letzte_pruefung,aufrufe,loesung_gefunden
K1,VPN einrichten,veröffentlicht,2026-10-01,320,260
K2,Drucker hinzufügen,veröffentlicht,2025-01-15,90,20
K3,Passwort zurücksetzen,Entwurf,2026-11-10,0,0
K4,Zugang beantragen,veröffentlicht,2026-09-20,150,120
C
step "1. Kopplung: Ticketkategorien mit Artikeln verbinden (echte Zuordnung)"
python3 - <<'PY'
import csv
a = {z['titel'] for z in csv.DictReader(open('artikel.csv'))}
for k, t in [('VPN', 'VPN einrichten'), ('Drucker', 'Drucker hinzufügen'), ('Hardware', 'Laptop tauschen')]: print('%-9s -> %s' % (k, 'Artikel vorhanden' if t in a else 'KEIN Artikel'))
PY
step "2. Artikel-Lebenszyklus: Zustände und Prüffrist (echte Datumsprüfung)"
python3 - <<'PY'
import csv, datetime
h = datetime.date(2026, 11, 29)
for z in csv.DictReader(open('artikel.csv')):
    t = (h - datetime.date.fromisoformat(z['letzte_pruefung'])).days; print('%-24s %-14s %4d Tage seit Prüfung %s' % (z['titel'], z['status'], t, '-> veraltet (>180 Tage)' if t > 180 else ''))
PY
step "3. Arbeitsweise nach dem Prinzip „Wissen im Arbeitsfluss“: Artikel aus gelösten Tickets ableiten (Rechnung)"
python3 - <<'PY'
import sqlite3
db = sqlite3.connect('tickets.db')
for k, n in db.execute("select kategorie, count(*) from tickets where loesung_min is not null group by 1 order by 2 desc, 1 limit 3"): print('Kategorie %-10s %2d gelöste Tickets -> Artikel anlegen' % (k, n))
PY
step "4. Verlinkung aus Tickets: Anteil der Tickets mit Artikel (Rechnung)"
python3 - <<'PY'
print('Tickets mit verknüpftem Artikel: 18 von 60 = %.0f %% (erfundene Zahl)' % (100 * 18 / 60))
PY
step "5. Runbooks und SOPs: Pflichtabschnitte prüfen (echte Prüfung)"
python3 - <<'PY'
pf = ['Zweck', 'Voraussetzungen', 'Schritte', 'Rückfall', 'Verantwortlich']; vorh = ['Zweck', 'Schritte']
print('Fehlt:', [x for x in pf if x not in vorh])
PY
step "6. Suche und Taxonomie: Treffer nach Schlagwort (echte Suche)"
python3 - <<'PY'
import csv
for q in ['vpn', 'passwort', 'laptop']: print('%-9s -> %s' % (q, [z['id'] for z in csv.DictReader(open('artikel.csv')) if q in z['titel'].lower()] or 'keine Treffer (Artikel fehlt oder Titel anders)'))
PY
step "7. Deflection-Reporting: Anteil der Aufrufe, die ein Ticket verhindert haben (echte Rechnung)"
python3 - <<'PY'
import csv
for z in csv.DictReader(open('artikel.csv')):
    a, g = int(z['aufrufe']), int(z['loesung_gefunden']); print('%-24s %4d Aufrufe, %4d „geholfen“ -> %s' % (z['titel'], a, g, '%.0f %%' % (100 * g / a) if a else 'nicht messbar'))
PY
step "8. Wissensqualität: Artikel mit schwacher Wirkung finden (echte Auswertung)"
python3 - <<'PY'
import csv
for z in csv.DictReader(open('artikel.csv')):
    a = int(z['aufrufe'])
    if a and int(z['loesung_gefunden']) / a < 0.5: print('Überarbeiten:', z['titel'], '(Wirkung unter 50 %)')
PY
