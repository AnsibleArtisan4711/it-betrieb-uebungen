#!/usr/bin/env bash
# Modul 11: Security, Compliance und Governance. Echte Prüfungen auf erfundenen Daten; keine Rechtsberatung.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
step "1. Berechtigungskonzept: Gruppen-Rollen-Zuordnung auf Überberechtigung prüfen (echte Mengenprüfung)"
python3 - <<'PY'
soll = {'agents': {'Agent'}, 'admins': {'Administrator'}}; ist = {'agents': {'Agent', 'Administrator'}, 'admins': {'Administrator'}}
for g in soll: print('%-8s zu viel: %s' % (g, sorted(ist[g] - soll[g]) or '-'))
PY
step "2. Daten- und Datenschutz: Felder mit Personenbezug erkennen (echte Mustersuche)"
python3 - <<'PY'
import re
for t in ['Bitte VPN für anna@lab.example freischalten', 'Drucker im 2. Stock defekt', 'Rückruf unter +49 30 1234567']:
    print('%-46s -> %s' % (t, 'enthält Personenbezug (E-Mail/Telefon)' if re.search(r'[^@\s]+@[^@\s]+|\+\d[\d ]{6,}', t) else 'kein Muster gefunden'))
PY
step "3. Audit und Nachweise: Änderungen aus einem Protokoll auswerten (echte Auswertung)"
cat > audit.log <<'L'
2026-11-20 anna Berechtigungsschema geändert SD
2026-11-21 ben Workflow geändert SD
2026-11-21 anna Benutzer zu Gruppe hinzugefügt admins
L
python3 - <<'PY'
import collections
c = collections.Counter(z.split()[1] for z in open('audit.log')); print('Änderungen je Person:', dict(c)); print('Zu Administratorgruppe:', [z.strip() for z in open('audit.log') if 'admins' in z])
PY
step "4. Härtung: Einstellungen gegen Soll vergleichen (echte Prüfung)"
python3 - <<'PY'
soll = {'MFA für Administratoren': True, 'Anonyme Portalanfragen': False, 'API-Token Laufzeit begrenzt': True}; ist = {'MFA für Administratoren': True, 'Anonyme Portalanfragen': True, 'API-Token Laufzeit begrenzt': False}
for k in soll: print('%-30s %s' % (k, 'ok' if soll[k] == ist[k] else 'ABWEICHUNG'))
PY
step "5. Governance-Standards: Namensmuster für Projekte und Gruppen prüfen (echte Prüfung)"
python3 - <<'PY'
import re
for n in ['SD-IT-Service', 'test123', 'HR-Anfragen']: print('%-14s -> %s' % (n, 'ok' if re.fullmatch(r'[A-Z]{2,4}-[A-Za-z-]+', n) else 'entspricht nicht dem Muster'))
PY
step "6. Compliance-Kontrollen: Kontrollen und Nachweise zuordnen (Tabelle)"
python3 - <<'PY'
for k, n in [('Änderungen sind genehmigt', 'Änderungsprotokoll'), ('Zugriffe werden überprüft', 'Review-Protokoll'), ('Aufbewahrung geregelt', 'Löschkonzept')]: print('%-30s -> %s' % (k, n))
PY
step "7. Risikomanagement: Risiko aus Wahrscheinlichkeit mal Auswirkung (Rechnung)"
python3 - <<'PY'
for n, w, a in [('Token im Chat veröffentlicht', 3, 4), ('Portal ohne Spamschutz', 2, 2)]: print('%-30s W=%d A=%d -> %d' % (n, w, a, w * a))
PY
step "8. Sicherheitsvorfall im Ticketsystem: Sofortmaßnahmen in Reihenfolge (Liste)"
python3 - <<'PY'
for i, s in enumerate(['Betroffene Konten sperren', 'Token widerrufen', 'Zugriffsprotokoll sichern', 'Berechtigungen prüfen', 'Betroffene informieren (nach Vorgabe)'], 1): print('%d. %s' % (i, s))
PY
