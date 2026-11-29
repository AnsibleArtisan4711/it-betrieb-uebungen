#!/usr/bin/env bash
# Modul 6: Service Catalog, Fulfillment und Knowledge. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Catalog Item Design: Variablen und Validierung (echte Prüfung)"
python3 - <<'PY'
import re
for n, w in [('E-Mail', 'anna@lab.example'), ('E-Mail', 'anna@'), ('Kostenstelle', 'KS-1234'), ('Kostenstelle', '1234')]:
    mu = r'[^@ ]+@[^@ ]+\.[a-z]+' if n == 'E-Mail' else r'KS-\d{4}'
    print('%-13s %-18s -> %s' % (n, w, 'gültig' if re.fullmatch(mu, w) else 'ungültig'))
PY
step "2. Request Fulfillment: Aufgaben je Zeile der Anfrage (Modell)"
python3 - <<'PY'
for r, t in [('RITM1', ['Genehmigung', 'Konto', 'Zugang']), ('RITM2', ['Bestellung', 'Auslieferung'])]: print(r, '->', len(t), 'Aufgaben:', ', '.join(t))
PY
step "3. Approvals: Regeln für Genehmiger (Modell)"
python3 - <<'PY'
for n, g in [('Standard-Software', 'Vorgesetzter'), ('Zugang Finanzsystem', 'Vorgesetzter und Datenverantwortlicher'), ('Passwort-Reset', 'keine')]: print('%-22s -> %s' % (n, g))
PY
step "4. Knowledge: Artikel mit Prüffrist (echte Datumsprüfung)"
python3 - <<'PY'
for t, tage in [('VPN einrichten', 40), ('Drucker hinzufügen', 420), ('Passwort zurücksetzen', 150)]: print('%-22s %3d Tage seit Prüfung %s' % (t, tage, '-> veraltet (> 180 Tage)' if tage > 180 else ''))
PY
step "5. Deflection: Anteil geholfener Aufrufe (echte Rechnung)"
python3 - <<'PY'
for n, a, h in [('VPN einrichten', 300, 240), ('Drucker hinzufügen', 100, 20), ('Passwort zurücksetzen', 0, 0)]: print('%-22s %3d Aufrufe, %3d geholfen -> %s' % (n, a, h, '%.0f %%' % (100 * h / a) if a else 'nicht messbar'))
PY
step "6. Virtual Agent: Absicht erkennen und übergeben (Regelmodell, kein Sprachmodell)"
python3 - <<'PY'
def antwort(t):
    t = t.lower()
    if 'passwort' in t: return 'Artikel Passwort zurücksetzen anbieten'
    if 'vpn' in t: return 'Artikel VPN einrichten anbieten'
    return 'an einen Agenten übergeben'
for t in ['Passwort vergessen', 'VPN geht nicht', 'Drucker brennt']: print('%-20s -> %s' % (t, antwort(t)))
PY
step "7. Service Offerings: Angebot, Ziel und Kopplung an SLAs (Tabelle)"
python3 - <<'PY'
for a, z in [('Standard-Support', '1440 Min Lösung'), ('Premium-Support', '240 Min Lösung')]: print('%-18s %s' % (a, z))
PY
step "8. Fehlerbilder: zu komplexe Kataloge erkennen (echte Zählung)"
python3 - <<'PY'
items = {'Zugang': 4, 'Hardware': 6, 'Sonderbestellung': 22}
for k, v in sorted(items.items()): print('%-18s %2d Variablen%s' % (k, v, ' -> zu komplex, aufteilen' if v > 15 else ''))
PY
