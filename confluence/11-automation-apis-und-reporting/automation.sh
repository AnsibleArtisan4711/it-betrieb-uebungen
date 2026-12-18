#!/usr/bin/env bash
# Modul 11: Automation, APIs und Reporting. Modelle mit einem erfundenen Wiki und einem lokalen Mock-Server auf 127.0.0.1; es läuft kein Confluence.
. "$(dirname "$0")/../lab.sh"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
lab_up; cp "$HERE/cf_daten.py" "$HERE/cf_lib.py" .; python3 cf_daten.py
step "1. REST-Nutzlast als JSON bauen und prüfen (Seite anlegen)"
python3 - <<'PY'
from cf_lib import *
n = {'type': 'page', 'title': 'Test', 'space': {'key': 'IT'}, 'body': {'storage': {'value': '<p>Hallo</p>', 'representation': 'storage'}}}
s = json.dumps(n, ensure_ascii=False); print(s); print('Schlüssel:', sorted(json.loads(s)))
print('Aufbau nach Fachwissen; die echte API-Version und Pflichtfelder in der Atlassian-Dokumentation prüfen.')
PY
step "2. Mock-Server starten und per HTTP abfragen (nicht Confluence)"
python3 - <<'PY'
from cf_lib import *
import threading, http.server, urllib.request
sp = [{'key': k, 'name': n} for k, n in q('select key,name from spaces order by key')]
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200); self.send_header('Content-Type', 'application/json'); self.end_headers(); self.wfile.write(json.dumps({'results': sp}, ensure_ascii=False).encode('utf-8'))
    def log_message(self, *a): pass
srv = http.server.HTTPServer(('127.0.0.1', 0), H); threading.Thread(target=srv.serve_forever, daemon=True).start()
r = urllib.request.urlopen('http://127.0.0.1:%d/mock/space' % srv.server_port).read().decode('utf-8')
print('Antwort des Mock-Servers:', r); srv.shutdown()
PY
step "3. Authentifizierung als Muster: Kopfzeile bauen (ohne echtes Token)"
python3 - <<'PY'
from cf_lib import *
import base64
print('Authorization: Basic ' + base64.b64encode(b'nutzer@lab.example:PLATZHALTER').decode())
print('Echte Zugangsdaten und Tokens gehören nie in Skripte oder Repositories.')
PY
step "4. Bericht: Seiten je Autor (CSV)"
python3 - <<'PY'
from cf_lib import *
import csv, sys
w = csv.writer(sys.stdout); w.writerow(['autor', 'seiten', 'aufrufe'])
for a, n, v in q('select autor,count(*),sum(ansichten) from pages group by 1 order by 2 desc,1'): w.writerow([a, n, v])
PY
step "5. Regel als Modell: Seiten mit Label runbook älter als 180 Tage melden"
python3 - <<'PY'
from cf_lib import *
treffer = [t for t, g in q('select p.title,p.geaendert from pages p join labels l on l.page=p.id where l.label="runbook"') if tage(g) > 180]
print('Meldung an Eigentümer:', treffer)
PY
step "6. Massenänderung zuerst als Trockenlauf: Labels setzen"
python3 - <<'PY'
from cf_lib import *
for pid, t in q('select id,title from pages where space="KB" and id not in (select page from labels)'): print('WÜRDE LABEL howto SETZEN:', t)
print('Trockenlauf: nichts geändert.')
PY
step "7. Rate Limit beachten: Wiederholungen mit Wartezeit (Modell der Rückoff-Logik)"
python3 - <<'PY'
from cf_lib import *
w = 1
for v in range(1, 5): print('Versuch %d: warte %d s' % (v, w)); w *= 2
print('Die echten Limits und Fehlercodes stehen in der Atlassian-Dokumentation und wurden nicht geprüft.')
PY
step "8. Bericht: wenig genutzte Seiten (Dashboard-Daten als JSON)"
python3 - <<'PY'
from cf_lib import *
print(json.dumps({'seiten': q('select count(*) from pages')[0][0], 'wenig_genutzt': [t for t, in q('select title from pages where ansichten<10 order by id')]}, ensure_ascii=False))
PY
