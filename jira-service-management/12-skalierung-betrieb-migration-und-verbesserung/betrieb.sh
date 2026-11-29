#!/usr/bin/env bash
# Modul 12: Skalierung, Betrieb, Migration und Verbesserung. Rechnungen mit erfundenen Zahlen; keine echten Limits oder Preise.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
step "1. Skalierung: Last je Agent und Queue (echte Rechnung auf erfundenen Tickets)"
python3 - <<'PY'
import sqlite3
for t, n in sqlite3.connect('tickets.db').execute("select team, count(*) from tickets where status in ('Open','In Progress') group by 1 order by 1"): print('%-14s %2d offene Tickets bei 2 Agents -> %.1f je Agent' % (t, n, n / 2))
PY
step "2. Betriebsprozesse: wiederkehrende Aufgaben mit Rhythmus (Tabelle)"
python3 - <<'PY'
for a, r in [('Queue-Review', 'wöchentlich'), ('Rechte-Review', 'vierteljährlich'), ('Automation-Regeln prüfen', 'halbjährlich')]: print('%-26s %s' % (a, r))
PY
step "3. Migration: Datenmengen und Dauer schätzen (Rechnung)"
python3 - <<'PY'
t, rate = 120000, 2000
print('%d Tickets bei %d je Stunde -> %.0f Stunden Importzeit (erfundene Rate)' % (t, rate, t / rate))
PY
step "4. Performance und Limits: Auslastung der Automationsregeln (Modell)"
python3 - <<'PY'
for r, n in [('Regel A', 1200), ('Regel B', 40)]: print('%-8s %5d Ausführungen/Monat %s' % (r, n, '-> prüfen (hohe Last)' if n > 1000 else ''))
PY
step "5. BCDR: Sicherung und Wiederherstellung - RPO und RTO (Rechnung)"
python3 - <<'PY'
print('Sicherung alle 24 h -> RPO bis 24 h; Wiederherstellung 6 h -> RTO 6 h; Anforderung RPO 4 h: %s' % ('LÜCKE' if 24 > 4 else 'ok'))
PY
step "6. Kostensteuerung: Lizenzen je Rolle und ungenutzte Plätze (Rechnung)"
python3 - <<'PY'
a, b, p = 40, 31, 20
print('Agent-Lizenzen %d, aktiv %d -> %d ungenutzt = %d EUR/Monat bei %d EUR (erfundener Preis)' % (a, b, a - b, (a - b) * p, p))
PY
step "7. Kontinuierliche Verbesserung: Maßnahmen nach Wirkung ordnen (echte Sortierung)"
python3 - <<'PY'
for n, w, a in sorted([('Artikel für Top-3-Themen', 8, 2), ('SLA-Vorlagen vereinheitlichen', 5, 3), ('Portal neu gestalten', 7, 8)], key=lambda x: -x[1] / x[2]): print('%-30s Wirkung %d Aufwand %d -> %.1f' % (n, w, a, w / a))
PY
step "8. Fehlersuche im Betrieb: Warteschlange wächst - Prüfreihenfolge (Programm)"
python3 - <<'PY'
def p(f):
    for n, ok in [('Zugang neuer Tickets normal', f['zug']), ('Agents verfügbar', f['ag']), ('Automation läuft', f['aut'])]:
        if not ok: return 'Ursache: ' + n + ' nicht erfüllt'
    return 'keine Ursache'
print(p(dict(zug=True, ag=False, aut=True)))
PY
