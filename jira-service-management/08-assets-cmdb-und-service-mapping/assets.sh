#!/usr/bin/env bash
# Modul 8: Assets (CMDB) und Service Mapping. Modelle mit erfundenen Assets (SQLite, Python); es läuft kein Jira Assets.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
cat > assets.csv <<'C'
id,name,typ,besitzer,standort
A1,LAP-01,Laptop,anna,Berlin
A2,LAP-02,Laptop,,Berlin
A3,SRV-DB,Server,it,RZ1
A4,SRV-WEB,Server,it,RZ1
A5,LAP-01,Laptop,anna,Berlin
C
step "1. Assets-Grundlagen: Objekttypen und Attribute aus einer CSV lesen (echt)"
python3 - <<'PY'
import csv, collections
r = list(csv.DictReader(open('assets.csv'))); print('Objekte:', len(r), '| Typen:', dict(collections.Counter(x['typ'] for x in r)))
PY
step "2. Beziehungen: Auswirkung eines Ausfalls entlang der Kanten (echte Graphensuche)"
python3 - <<'PY'
k = {'SRV-DB': ['SRV-WEB'], 'SRV-WEB': ['Dienst Webshop'], 'LAP-01': []}
def betroffen(a, s=None):
    s = s or set()
    for n in k.get(a, []):
        if n not in s: s.add(n); betroffen(n, s)
    return s
print('Fällt SRV-DB aus, sind betroffen:', sorted(betroffen('SRV-DB')))
PY
step "3. Import und Synchronisation: Datensätze mit Schlüssel abgleichen (echt)"
python3 - <<'PY'
import csv
quelle = {'LAP-01': 'anna', 'LAP-03': 'ben'}; ist = {z['name']: z['besitzer'] for z in csv.DictReader(open('assets.csv'))}
print('neu:', sorted(set(quelle) - set(ist))); print('entfallen:', sorted(set(ist) - set(quelle)))
PY
step "4. Datenqualität: Duplikate und leere Pflichtfelder (echte Prüfung)"
python3 - <<'PY'
import csv, collections
r = list(csv.DictReader(open('assets.csv')))
print('Doppelte Namen:', [n for n, c in collections.Counter(x['name'] for x in r).items() if c > 1]); print('Ohne Besitzer:', [x['name'] for x in r if not x['besitzer']])
PY
step "5. Assets in Tickets: Ticket mit betroffenem Asset verknüpfen (Modell)"
python3 - <<'PY'
t = {'SD-5': 'LAP-02', 'SD-9': 'SRV-WEB'}
for k, a in t.items(): print('%s -> Asset %s' % (k, a))
PY
step "6. Service Mapping: Dienst und seine Komponenten (echte Gruppierung)"
python3 - <<'PY'
m = {'Webshop': ['SRV-WEB', 'SRV-DB'], 'Mail': ['SRV-MX']}
for d, c in m.items(): print('%-8s hängt an %d Komponente(n): %s' % (d, len(c), ', '.join(c)))
PY
step "7. Sicherheit für Assets: Zugriffsrechte auf Objekttypen (Modell)"
python3 - <<'PY'
for r, a in [('Agent', 'lesen'), ('Asset-Manager', 'lesen, ändern'), ('Administrator', 'alles')]: print('%-14s %s' % (r, a))
PY
step "8. Fehlersuche: Asset nicht gefunden - Prüfreihenfolge (Programm)"
python3 - <<'PY'
def p(f):
    for n, ok in [('Objekt existiert', f['ex']), ('Schema sichtbar', f['sch']), ('Importlauf erfolgreich', f['imp'])]:
        if not ok: return 'Ursache: ' + n + ' nicht erfüllt'
    return 'keine Ursache'
print(p(dict(ex=True, sch=True, imp=False)))
PY
