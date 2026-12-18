# Übung Modul 06: Datenschutz, Cybersecurity und AI-Tech-Regulierung

| | |
|---|---|
| **Geschätzte Zeit** | 2 bis 3 Stunden (Schätzung) |
| **Umgebung** | siehe [werkzeuge-einrichten.md](../werkzeuge-einrichten.md) |

> [!WARNING]
> **Entwurf.** Nur in einer Übungsumgebung (VM oder Container) mit erfundenen Daten ausführen. Alle Namen und Zahlen sind erfunden. Die Beispiele sind keine Rechts-, Steuer- oder Anlageberatung.

## Lernziele

- Die Programme aus den Lerneinheiten dieses Moduls anlegen, ausführen und die Ausgabe deuten.
- Jedes Programm um die in den Aufgaben verlangte Erweiterung ergänzen und das Ergebnis prüfen.
- Die Fragen zu den Grundlagen ohne Programm beantworten.

## Voraussetzungen

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 06.

## Hintergrund

Datenschutz und Sicherheit lassen sich teilweise automatisch prüfen: ein Verzeichnis der Verarbeitungstätigkeiten auf besondere Datenkategorien, Benutzerkonten auf lange Inaktivität, Ressourcen gegen eine Baseline mit gewichteten Funden. Das ersetzt keine rechtliche Prüfung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug06`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Erweitere das Verarbeitungsverzeichnis-Programm um eine Prüfung, ob besonders sensible Daten (Liste: `Gesundheit`, `Religion`) vorkommen, und gib dafür einen Hinweis auf eine Folgenabschätzung aus.

### Aufgabe 7 (praktisch)

Schreibe ein Skript, das aus einer Liste von Benutzern mit `letzter_login`-Datum alle Konten findet, die seit mehr als 90 Tagen nicht genutzt wurden.

### Aufgabe 8 (schwer/praktisch)

Ergänze die Baseline-Prüfung aus 6.6 um eine Bewertung: Jeder Fund erhält ein Gewicht (öffentlich erreichbar = 5, unverschlüsselt = 3, kein Backup = 2, gefährlicher Port = 4), und das Programm gibt je Ressource die Summe aus.

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 7 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug06 && cd ~/ug06 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/06/ug06
```

### Aufgabe 6: Basisprogramm aus Lerneinheit 6.1

Das Programm steht im Skript in Lerneinheit 6.1. Lege es als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
GRUNDLAGEN = {"einwilligung", "vertrag", "rechtliche_pflicht", "berechtigtes_interesse"}

vvt = [
    {"name": "Kundenkonten", "zweck": "Vertragserfuellung", "grundlage": "vertrag",
     "daten": ["Name", "E-Mail"], "dauer_monate": 36, "dienstleister": None},
    {"name": "Newsletter", "zweck": "Marketing", "grundlage": "",
     "daten": ["E-Mail"], "dauer_monate": 12, "dienstleister": "MailTool"},
    {"name": "Server-Logs", "zweck": "Betrieb und Sicherheit", "grundlage": "berechtigtes_interesse",
     "daten": ["IP-Adresse"], "dauer_monate": None, "dienstleister": None},
    {"name": "Support-Tickets", "zweck": "Kundensupport", "grundlage": "vertrag",
     "daten": ["Name", "E-Mail", "Freitext"], "dauer_monate": 24, "dienstleister": "TicketTool"},
]
avv_vorhanden = {"TicketTool"}

for v in vvt:
    luecken = []
    if v["grundlage"] not in GRUNDLAGEN:
        luecken.append("keine gueltige Rechtsgrundlage")
    if v["dauer_monate"] is None:
        luecken.append("Speicherdauer fehlt")
    if v["dienstleister"] and v["dienstleister"] not in avv_vorhanden:
        luecken.append(f"AVV mit {v['dienstleister']} fehlt")
    print(f"{v['name']:16s}", "OK" if not luecken else "; ".join(luecken))
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Kundenkonten     OK
Newsletter       keine gueltige Rechtsgrundlage; AVV mit MailTool fehlt
Server-Logs      Speicherdauer fehlt
Support-Tickets  OK
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe6.py <<'PYEOF'

SENSIBEL = {"Gesundheit", "Religion"}
for v in vvt:
    if SENSIBEL & set(v["daten"]):
        print(f"{v['name']}: besondere Datenkategorie, Folgenabschaetzung pruefen")
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Kundenkonten     OK
Newsletter       keine gueltige Rechtsgrundlage; AVV mit MailTool fehlt
Server-Logs      Speicherdauer fehlt
Support-Tickets  OK
```

Im Beispielverzeichnis kommt keine sensible Datenart vor, deshalb gibt die Erweiterung nichts aus. Trage `"Gesundheit"` bei einer Verarbeitung ein, dann erscheint der Hinweis.

### Aufgabe 7

Lege das Programm als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
from datetime import date, timedelta
heute = date(2026, 11, 1)
konten = [("anna", "2026-10-30"), ("ben", "2026-06-01"), ("cleo", "2026-09-15")]
for name, login in konten:
    if date.fromisoformat(login) < heute - timedelta(days=90):
        print("Inaktiv:", name, login)
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Inaktiv: ben 2026-06-01
```

### Aufgabe 8: Basisprogramm aus Lerneinheit 6.6

Das Programm steht im Skript in Lerneinheit 6.6. Lege es als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
ressourcen = [
    {"typ": "speicher",  "name": "kunden-export", "oeffentlich": True,  "verschluesselt": True,  "backup": True},
    {"typ": "datenbank", "name": "prod-db",       "oeffentlich": False, "verschluesselt": False, "backup": True},
    {"typ": "datenbank", "name": "test-db",       "oeffentlich": True,  "verschluesselt": True,  "backup": False},
    {"typ": "firewall",  "name": "fw-1",          "offene_ports": [22, 443, 5432]},
]
GEFAEHRLICH = {22: "SSH", 3389: "RDP", 5432: "PostgreSQL", 3306: "MySQL"}

for r in ressourcen:
    funde = []
    if r["typ"] in ("speicher", "datenbank"):
        if r["oeffentlich"]:
            funde.append("oeffentlich erreichbar")
        if not r["verschluesselt"]:
            funde.append("nicht verschluesselt")
        if r["typ"] == "datenbank" and not r["backup"]:
            funde.append("kein Backup")
    if r["typ"] == "firewall":
        for port in r["offene_ports"]:
            if port in GEFAEHRLICH:
                funde.append(f"Port {port} ({GEFAEHRLICH[port]}) offen")
    print(f"{r['name']:14s}", "OK" if not funde else "; ".join(funde))
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
kunden-export  oeffentlich erreichbar
prod-db        nicht verschluesselt
test-db        oeffentlich erreichbar; kein Backup
fw-1           Port 22 (SSH) offen; Port 5432 (PostgreSQL) offen
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe8.py <<'PYEOF'

for r in ressourcen:
    punkte = 0
    if r["typ"] in ("speicher", "datenbank"):
        punkte += 5 if r["oeffentlich"] else 0
        punkte += 3 if not r["verschluesselt"] else 0
        punkte += 2 if r["typ"] == "datenbank" and not r["backup"] else 0
    if r["typ"] == "firewall":
        punkte += 4 * sum(1 for p in r["offene_ports"] if p in GEFAEHRLICH)
    print(r["name"], punkte)
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
kunden-export  oeffentlich erreichbar
prod-db        nicht verschluesselt
test-db        oeffentlich erreichbar; kein Backup
fw-1           Port 22 (SSH) offen; Port 5432 (PostgreSQL) offen
kunden-export 5
prod-db 3
test-db 7
fw-1 8
```

### Aufräumen

```bash
cd ~ && rm -rf ug06 && echo entfernt
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
entfernt
```

## Hinweise

- Die Programme und Zahlen stammen aus dem Skript; die Ausgaben stehen so da, wie sie beim Lauf im Container entstanden sind.
- Die Kontrollfragen und ihre Lösungen sind aus dem Skript übernommen; Rechenwerte darin wurden hier nicht neu nachgerechnet.
- Zahlen im Beispiel sind erfunden und ersetzen keine Beratung.

## Kontrollfragen

1. Erkläre den Unterschied zwischen Verantwortlichem und Auftragsverarbeiter und gib ein Beispiel für ein SaaS-Unternehmen.
2. Nenne vier Rechtsgrundlagen der DSGVO und beschreibe, wann eine Einwilligung nicht gültig ist.
3. Was bedeutet STRIDE, und welcher Buchstabe passt zu einem Mandantenleck?
4. Warum sind pseudonymisierte Daten weiterhin personenbezogen, und wie unterscheidet sich das von Anonymisierung?
5. Ein Vorfall wird am Freitag um 16:00 Uhr festgestellt. Bis wann ist eine 72-Stunden-Meldung nach DSGVO nötig? Welche Konsequenz hat das für die Bereitschaft?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Eine mögliche Ergänzung:



Der Schnitt zweier Mengen (`&`) ist nicht leer, wenn mindestens eine sensible Datenart vorkommt. Im Beispiel-VVT erscheint kein Treffer; fügt man `"Gesundheit"` einer Verarbeitung hinzu, wird sie gemeldet.

**Aufgabe 7:** Mögliche Lösung:



Die Grenze liegt am 3. August 2026; nur `ben` (1. Juni) ist länger inaktiv.

**Aufgabe 8:** Mögliche Lösung (die Liste `ressourcen` und `GEFAEHRLICH` aus 6.6 vorausgesetzt):



Ergebnis: `kunden-export` 5, `prod-db` 3, `test-db` 7, `fw-1` 8. Die Firewall hat die höchste Punktzahl (zwei gefährliche Ports), gefolgt von der öffentlichen Testdatenbank ohne Backup.

**Kontrollfrage zu Aufgabe 1:** Der Verantwortliche entscheidet über Zwecke und Mittel, der Auftragsverarbeiter verarbeitet nach Weisung. Ein SaaS-Unternehmen ist für Daten, die Kunden in die Software eingeben, meist Auftragsverarbeiter, für seine eigenen Kundenkonten, Rechnungs- und Marketingdaten Verantwortlicher.

**Kontrollfrage zu Aufgabe 2:** Einwilligung, Vertrag, rechtliche Verpflichtung, berechtigtes Interesse (außerdem lebenswichtige Interessen und öffentliches Interesse). Eine Einwilligung ist nicht gültig, wenn sie nicht freiwillig, nicht informiert oder nicht eindeutig ist, zum Beispiel bei vorangekreuztem Kästchen, gebündelt mit anderen Bedingungen oder wenn der Widerruf erschwert wird.

**Kontrollfrage zu Aufgabe 3:** Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, Elevation of Privilege. Das Mandantenleck ist ein Fall von *Information Disclosure* (I).

**Kontrollfrage zu Aufgabe 4:** Pseudonymisierte Daten lassen sich mit Zusatzinformationen (zum Beispiel dem Schlüssel) wieder einer Person zuordnen, deshalb bleiben sie personenbezogen und unterliegen der DSGVO. Bei der Anonymisierung ist die Zuordnung auch mit vertretbarem Aufwand nicht mehr möglich; dann gilt die DSGVO nicht mehr, was aber hohe Anforderungen an den Nachweis stellt.

**Kontrollfrage zu Aufgabe 5:** Fristbeginn ist die Feststellung (Freitag 16:00 Uhr); 72 Stunden später ist Montag 16:00 Uhr. Wochenenden verlängern die Frist nicht, deshalb müssen Zuständige am Wochenende erreichbar sein, oder es braucht einen Bereitschaftsplan.

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 06, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
