#!/usr/bin/env bash
# Modul 12: Kosten, Skalierung, Resilienz, Roadmap und Troubleshooting. Modelle mit einem erfundenen Wiki; es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. Kostenmodell: Nutzer mal Preis (erfundener Preis)"
python3 - <<'PY'
from cf_lib import *
preis = 5.0; n = q('select count(*) from users where aktiv=1')[0][0]
print('aktive Nutzer %d, Preis je Nutzer und Monat %.2f EUR (erfunden) -> %.2f EUR' % (n, preis, n * preis))
print('Echte Preise und Stufen: bei Atlassian nachsehen; sie ändern sich.')
PY
step "2. Sparen: aktive Konten ohne Anmeldung in 45 Tagen"
python3 - <<'PY'
from cf_lib import *
x = [n for n, g, a, l in q('select * from users') if a and tage(l) > 45]
print('bereits deaktiviert:', [n for n, g, a, l in q('select * from users') if not a])
print('aktiv, aber seit über 45 Tagen ohne Anmeldung:', x, '-> mögliche Einsparung %.2f EUR je Monat' % (len(x) * 5.0))
PY
step "3. Skalierung: Größe in Seiten und Text"
python3 - <<'PY'
from cf_lib import *
print('Seiten:', q('select count(*) from pages')[0][0], '| Zeichen im Text:', sum(len(b) for b, in q('select body from pages')))
PY
step "4. Resilienz: Sicherung der Wiki-Datenbank (echt, SQLite)"
python3 - <<'PY'
from cf_lib import *
import sqlite3
b = sqlite3.connect('backup.db'); db.backup(b)
print('Seiten in der Kopie:', b.execute('select count(*) from pages').fetchone()[0], '| Integritätsprüfung:', b.execute('pragma integrity_check').fetchone()[0])
PY
step "5. RPO und RTO: Sicherungsabstand und Wiederanlauf (Rechnung)"
python3 - <<'PY'
from cf_lib import *
print('Sicherung alle 24 h -> RPO bis 24 h; Wiederanlauf nach Plan 4 h -> RTO 4 h (Beispielwerte)')
PY
step "6. Roadmap: Maßnahmen nach Aufwand und Nutzen sortieren (Modell)"
python3 - <<'PY'
from cf_lib import *
m = [('Labels vereinheitlichen', 2, 4), ('Altbestand archivieren', 3, 5), ('Freigabeprozess einführen', 5, 4)]
for n, a, nutzen in sorted(m, key=lambda x: x[2] / x[1], reverse=True): print('%-28s Nutzen/Aufwand %.2f' % (n, nutzen / a))
PY
step "7. Troubleshooting: Symptom zu erstem Prüfschritt (Prüfreihenfolge)"
python3 - <<'PY'
from cf_lib import *
for s, p in [('Seite nicht auffindbar', 'Label, Status, Berechtigung, Suchindex'), ('Zugriff verweigert', 'Space-Recht, Seitenbeschränkung, Gruppe'), ('Makro zeigt Fehler', 'Anwendung installiert, Version, Browserkonsole')]: print('%-24s -> %s' % (s, p))
PY
step "8. Abschlussbericht: Kennzahlen des Wikis"
python3 - <<'PY'
from cf_lib import *
print(json.dumps({'spaces': q('select count(*) from spaces')[0][0], 'seiten': q('select count(*) from pages')[0][0], 'entwuerfe': q("select count(*) from pages where status='draft'")[0][0], 'ohne_label': q('select count(*) from pages where id not in (select page from labels)')[0][0]}))
PY
