#!/usr/bin/env bash
# Modul 10: Integrationen, APIs und Observability. Echt: lokaler HTTP-Testserver auf 127.0.0.1 (kein Jira, keine echte Atlassian-API); Pfade, Felder und Statuscodes sind erfunden.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/jsm_daten.py" .; python3 jsm_daten.py
cat > server.py <<'PY'
import http.server, json
T = {'SD-1': {'key': 'SD-1', 'status': 'Open', 'summary': 'VPN geht nicht'}}
class H(http.server.BaseHTTPRequestHandler):
    def _s(s, c, d): s.send_response(c); s.send_header('Content-Type', 'application/json'); s.end_headers(); s.wfile.write(json.dumps(d).encode())
    def do_GET(s):
        if s.headers.get('Authorization') != 'Bearer testtoken': return s._s(401, {'fehler': 'nicht angemeldet'})
        k = s.path.rsplit('/', 1)[-1]; s._s(200, T[k]) if k in T else s._s(404, {'fehler': 'unbekannt'})
    def do_POST(s):
        n = int(s.headers.get('Content-Length', 0)); d = json.loads(s.rfile.read(n) or b'{}')
        if 'summary' not in d: return s._s(400, {'fehler': 'summary fehlt'})
        k = 'SD-%d' % (len(T) + 1); T[k] = dict(key=k, status='Open', **d); s._s(201, T[k])
    def log_message(s, *a): pass
http.server.HTTPServer(('127.0.0.1', 18133), H).serve_forever()
PY
python3 server.py & SRV=$!; sleep 1
cat > client.py <<'PY'
import urllib.request, json
def call(m, p, d=None, tok='testtoken'):
    r = urllib.request.Request('http://127.0.0.1:18133' + p, method=m, data=json.dumps(d).encode() if d is not None else None, headers={'Authorization': 'Bearer ' + tok, 'Content-Type': 'application/json'})
    try: x = urllib.request.urlopen(r); return x.status, json.load(x)
    except urllib.error.HTTPError as e: return e.code, json.load(e)
PY
step "1. Integrationsmuster: Punkt-zu-Punkt, Webhook, Ereignis (Zuordnung)"
python3 - <<'PY'
for m, w in [('Punkt-zu-Punkt', 'zwei Systeme direkt gekoppelt'), ('Webhook', 'Sender ruft Empfänger bei Ereignis auf'), ('Ereignisbus', 'viele Sender und Empfänger entkoppelt')]: print('%-16s %s' % (m, w))
PY
step "2. REST-Grundlagen: Ticket lesen mit und ohne Token (lokaler Testserver)"
python3 - <<'PY'
from client import call
print(call('GET', '/api/ticket/SD-1')); print(call('GET', '/api/ticket/SD-1', tok='falsch')); print(call('GET', '/api/ticket/SD-9'))
PY
step "3. Webhooks und Automation: Ticket per POST anlegen, Fehlerfall ohne Pflichtfeld (lokaler Testserver)"
python3 - <<'PY'
from client import call
print(call('POST', '/api/ticket', {'summary': 'Drucker offline'})); print(call('POST', '/api/ticket', {'text': 'ohne summary'}))
PY
step "4. ChatOps: Chatbefehl in einen API-Aufruf übersetzen (echte Textauswertung)"
python3 - <<'PY'
from client import call
cmd = '/ticket SD-1'; teile = cmd.split(); print(cmd, '->', call('GET', '/api/ticket/' + teile[1]))
PY
step "5. Observability: Metriken mit Schwellen zu Tickets machen (Regelmodell)"
python3 - <<'PY'
for m, w, s in [('CPU %', 92, 90), ('Antwortzeit ms', 180, 500)]: print('%-15s Wert %4d Schwelle %4d -> %s' % (m, w, s, 'Ticket anlegen' if w > s else 'ok'))
PY
step "6. Event-Management: doppelte Ereignisse entfernen (echte Deduplikation)"
python3 - <<'PY'
e = [('db-01', 'CPU', '10:00'), ('db-01', 'CPU', '10:01'), ('web-01', 'Antwort', '10:02')]
seen = {}
for h, t, z in e: seen.setdefault((h, t), z)
print('%d Ereignisse -> %d Tickets' % (len(e), len(seen)), sorted(seen))
PY
step "7. Integrationen testen: Testfälle für Erfolg, Auth-Fehler und Ungültig (echte Prüfung)"
python3 - <<'PY'
from client import call
fälle = [('GET', '/api/ticket/SD-1', None, 'testtoken', 200), ('GET', '/api/ticket/SD-1', None, 'x', 401), ('POST', '/api/ticket', {}, 'testtoken', 400)]
for m, p, d, t, soll in fälle: ist = call(m, p, d, t)[0]; print('%-5s %-18s soll %d ist %d %s' % (m, p, soll, ist, 'ok' if ist == soll else 'FEHLER'))
PY
step "8. Fehlerbehebung: Statuscodes den Ursachen zuordnen (Tabelle)"
python3 - <<'PY'
for c, u in [(400, 'Pflichtfeld oder Format falsch'), (401, 'Token fehlt oder abgelaufen'), (403, 'Token ohne Berechtigung'), (404, 'Pfad oder Objekt unbekannt'), (429, 'zu viele Aufrufe, später wiederholen')]: print(c, u)
PY
kill $SRV 2>/dev/null
