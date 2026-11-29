#!/usr/bin/env bash
# Modul 12: Lifecycle: Updates, Releases, Migration und BCDR. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. Update Sets: Reihenfolge nach Abhängigkeiten (echte Sortierung)"
python3 - <<'PY'
import graphlib
g = {'Tabelle X': set(), 'Regel Y': {'Tabelle X'}, 'Formular Z': {'Tabelle X', 'Regel Y'}}
print(' -> '.join(graphlib.TopologicalSorter(g).static_order()))
PY
step "2. Upgrade-Prozess: Regressionstests vorher und nachher (echter Vergleich)"
python3 - <<'PY'
vor = {'Anmeldung': 'ok', 'Incident anlegen': 'ok', 'Katalog': 'ok'}; nach = {'Anmeldung': 'ok', 'Incident anlegen': 'ok', 'Katalog': 'FEHLER'}
for k in sorted(vor): print('%-18s vorher %-3s nachher %-6s %s' % (k, vor[k], nach[k], '' if vor[k] == nach[k] else '<- prüfen'))
PY
step "3. Release Management: Freeze Window und Go/No-Go (echte Prüfung)"
python3 - <<'PY'
from datetime import date
freeze = (date(2026, 12, 18), date(2027, 1, 3))
for d in (date(2026, 12, 10), date(2026, 12, 20)): print(d, '->', 'No-Go (Freeze)' if freeze[0] <= d <= freeze[1] else 'Go möglich')
PY
step "4. Migration und Cutover: Datenmenge und Dauer (Rechnung)"
python3 - <<'PY'
print('%d Datensätze bei %d je Stunde -> %d Stunden (erfundene Rate)' % (200000, 5000, 200000 // 5000)); print('Rückfallplan: Quellsystem bleibt bis Abnahme schreibgeschützt erhalten')
PY
step "5. Backup und Restore: Wiederherstellungstest mit Prüfsumme (echt)"
python3 - <<'PY'
import hashlib, sqlite3, shutil
shutil.copy('sn.db', 'sn_sicherung.db')
h = lambda f: hashlib.sha256(open(f, 'rb').read()).hexdigest()
print('Sicherung identisch zum Original:', h('sn.db') == h('sn_sicherung.db'))
d = sqlite3.connect('sn_sicherung.db'); print('Incidents in der Sicherung:', d.execute('select count(*) from incident').fetchone()[0])
PY
step "6. BCDR: RPO und RTO gegen Anforderung (Rechnung)"
python3 - <<'PY'
print('Sicherung alle 24 h -> RPO bis 24 h; Wiederherstellung 6 h -> RTO 6 h; Anforderung RPO 4 h:', 'LÜCKE' if 24 > 4 else 'ok')
PY
step "7. Performance nach Upgrade: Baseline gegen neue Messung (echte Rechnung)"
python3 - <<'PY'
for n, b, a in [('Listenaufbau ms', 800, 950), ('Speichern ms', 300, 290)]: print('%-16s vorher %4d nachher %4d -> %+.0f %%%s' % (n, b, a, 100 * (a - b) / b, ' (prüfen)' if (a - b) / b > 0.1 else ''))
PY
step "8. Continual Improvement: Maßnahmen nach Wirkung durch Aufwand ordnen (echte Sortierung)"
python3 - <<'PY'
m = [('Artikel für Top-3-Themen', 8, 2), ('Eskalationsregeln vereinfachen', 5, 3), ('Portal neu gestalten', 7, 8)]
for n, w, a in sorted(m, key=lambda x: -x[1] / x[2]): print('%-32s Wirkung %d Aufwand %d -> %.1f' % (n, w, a, w / a))
PY
