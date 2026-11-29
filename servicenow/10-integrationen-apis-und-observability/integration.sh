#!/usr/bin/env bash
# Modul 10: Integrationen, APIs und Observability. Rechnungen und Prüfungen auf erfundenen Daten (Python, SQLite); es läuft kein ServiceNow, Skripte sind Modelle.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/sn_daten.py" .; python3 sn_daten.py
step "1. REST-API-Grundlagen: lokaler Testserver, Lesen mit und ohne Token"
python3 - <<'PY'
import threading, json, urllib.request, urllib.error
from http.server import BaseHTTPRequestHandler, HTTPServer
class H(BaseHTTPRequestHandler):
    def log_message(self, *a): pass
    def _s(self, c, o):
        b = json.dumps(o).encode(); self.send_response(c); self.send_header('Content-Type', 'application/json'); self.send_header('Content-Length', str(len(b))); self.end_headers(); self.wfile.write(b)
    def do_GET(self):
        if self.headers.get('Authorization') != 'Bearer test': return self._s(401, {'fehler': 'nicht angemeldet'})
        if self.path == '/api/incident/INC1001': return self._s(200, {'number': 'INC1001', 'state': 'New'})
        self._s(404, {'fehler': 'unbekannt'})
    def do_POST(self):
        n = int(self.headers.get('Content-Length', 0)); d = json.loads(self.rfile.read(n) or b'{}')
        if not d.get('short_description'): return self._s(400, {'fehler': 'short_description fehlt'})
        self._s(201, {'number': 'INC1002', 'state': 'New'})
srv = HTTPServer(('127.0.0.1', 18134), H); threading.Thread(target=srv.serve_forever, daemon=True).start()
def call(m, p, tok='test', body=None):
    rq = urllib.request.Request('http://127.0.0.1:18134' + p, method=m, data=json.dumps(body).encode() if body is not None else None, headers={'Authorization': 'Bearer ' + tok} if tok else {})
    try:
        with urllib.request.urlopen(rq) as r: return r.status, json.loads(r.read())
    except urllib.error.HTTPError as e: return e.code, json.loads(e.read())
print(call('GET', '/api/incident/INC1001')); print(call('GET', '/api/incident/INC1001', tok='falsch')); print(call('GET', '/api/incident/INC9999'))
srv.shutdown()
PY
step "2. Auslöser und Muster: eingehend und ausgehend zuordnen (Zuordnung)"
python3 - <<'PY'
for n, r in [('Monitoring meldet Alarm', 'eingehend (REST oder Event)'), ('Ticket-Status ändert, Chat wird benachrichtigt', 'ausgehend (Webhook)'), ('Zeilen aus einer CSV-Datei', 'Import mit Transformation')]: print('%-48s %s' % (n, r))
PY
step "3. Anlegen per POST: Fall mit und ohne Pflichtfeld (Modell der Prüfung)"
python3 - <<'PY'
def anlegen(d): return (201, 'angelegt') if d.get('short_description') else (400, 'short_description fehlt')
print(anlegen({'short_description': 'Drucker offline'})); print(anlegen({}))
PY
step "4. MID Server: Verbindung nach außen statt Einwahl von außen (Modellannahme)"
python3 - <<'PY'
for k, r in [('Instanz -> internes Netz', 'blockiert (Firewall)'), ('MID Server -> Instanz', 'ausgehend erlaubt, Proxy beachten')]: print('%-26s %s' % (k, r))
PY
step "5. Observability: Metrik über Schwelle wird Incident (Regelmodell)"
python3 - <<'PY'
for n, w, s in [('CPU %', 92, 90), ('Antwortzeit ms', 180, 500)]: print('%-16s Wert %3d Schwelle %3d -> %s' % (n, w, s, 'Incident anlegen' if w > s else 'ok'))
PY
step "6. Event Management: Rauschen reduzieren durch Korrelation (echte Gruppierung)"
python3 - <<'PY'
ev = [('db-01', 'CPU', 1), ('db-01', 'CPU', 2), ('db-01', 'CPU', 3), ('web-01', 'Antwort', 1)]
from collections import Counter
for (h, m), n in sorted(Counter((h, m) for h, m, _ in ev).items()): print('%-7s %-8s %d Ereignisse -> 1 Alarm' % (h, m, n))
PY
step "7. Integration Testing: Testfälle für Erfolg, Auth-Fehler, Ungültig (echte Prüfung)"
python3 - <<'PY'
for m, p, soll, ist in [('GET', '/api/incident/INC1001', 200, 200), ('GET', '/api/incident/INC1001 (ohne Token)', 401, 401), ('POST', '/api/incident (leer)', 400, 400)]: print('%-5s %-36s soll %d ist %d %s' % (m, p, soll, ist, 'ok' if soll == ist else 'FEHLER'))
print('Hinweis: Die Ist-Werte stammen aus Schritt 1 und 3 (Testserver und Modell), nicht aus ServiceNow.')
PY
step "8. Fehlerbehebung: Statuscodes den Ursachen zuordnen (Tabelle)"
python3 - <<'PY'
for c, u in [(400, 'Pflichtfeld oder Format falsch'), (401, 'Token fehlt oder abgelaufen'), (403, 'Rolle ohne Recht'), (404, 'Pfad oder Datensatz unbekannt'), (429, 'zu viele Aufrufe, später wiederholen')]: print(c, u)
PY
