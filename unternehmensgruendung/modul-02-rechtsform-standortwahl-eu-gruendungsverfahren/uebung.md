# Übung Modul 02: Rechtsform, Standortwahl und EU-Gründungsverfahren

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 02.

## Hintergrund

Die Wahl der Rechtsform und der Weg durch das Gründungsverfahren bestehen aus Schritten mit Abhängigkeiten und Fristen. Kleine Programme helfen, solche Abläufe zu ordnen: Beteiligungen erdienen sich über **Vesting**, Aufgaben haben Fristen, und der **kritische Pfad** bestimmt, wie lange eine Gründung mindestens dauert.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug02`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Erweitere die Funktion `verdient` aus 2.7 um einen Parameter `good_leaver`: Ist er wahr, wird ein Mindestanteil von 25 % der bisher verdienten Anteile zusätzlich gewährt. Gib die Werte für Austritt nach 6, 18 und 36 Monaten aus.

### Aufgabe 7 (praktisch)

Schreibe ein Skript, das aus der Liste in 2.4 alle Aufgaben mit einer Frist in den nächsten 30 Tagen ausgibt.

### Aufgabe 8 (schwer/praktisch)

Erweitere das Programm aus 2.3 so, dass es zusätzlich den kritischen Pfad (die Schrittfolge, die die Gesamtdauer bestimmt) ausgibt.

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 8 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug02 && cd ~/ug02 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/02/ug02
```

### Aufgabe 6: Basisprogramm aus Lerneinheit 2.7

Das Programm steht im Skript in Lerneinheit 2.7. Lege es als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
def verdient(anteil_prozent, monate, cliff=12, periode=48):
    if monate < cliff:
        return 0.0
    return round(anteil_prozent * min(monate, periode) / periode, 2)

gruender = {"Anna": 40.0, "Ben": 35.0, "Cleo": 25.0}
for austritt in (6, 12, 30, 60):
    zeile = {n: verdient(a, austritt) for n, a in gruender.items()}
    print(f"Austritt nach {austritt:2d} Monaten:", zeile)
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Austritt nach  6 Monaten: {'Anna': 0.0, 'Ben': 0.0, 'Cleo': 0.0}
Austritt nach 12 Monaten: {'Anna': 10.0, 'Ben': 8.75, 'Cleo': 6.25}
Austritt nach 30 Monaten: {'Anna': 25.0, 'Ben': 21.88, 'Cleo': 15.62}
Austritt nach 60 Monaten: {'Anna': 40.0, 'Ben': 35.0, 'Cleo': 25.0}
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe6.py <<'PYEOF'

def verdient(anteil, monate, cliff=12, periode=48, good_leaver=False):
    if monate < cliff:
        basis = 0.0
    else:
        basis = anteil * min(monate, periode) / periode
    bonus = 0.25 * basis if good_leaver else 0.0
    return round(basis + bonus, 2)

for m in (6, 18, 36):
    print(m, verdient(40.0, m), verdient(40.0, m, good_leaver=True))
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Austritt nach  6 Monaten: {'Anna': 0.0, 'Ben': 0.0, 'Cleo': 0.0}
Austritt nach 12 Monaten: {'Anna': 10.0, 'Ben': 8.75, 'Cleo': 6.25}
Austritt nach 30 Monaten: {'Anna': 25.0, 'Ben': 21.88, 'Cleo': 15.62}
Austritt nach 60 Monaten: {'Anna': 40.0, 'Ben': 35.0, 'Cleo': 25.0}
6 0.0 0.0
18 15.0 18.75
36 30.0 37.5
```

### Aufgabe 7: Basisprogramm aus Lerneinheit 2.4

Das Programm steht im Skript in Lerneinheit 2.4. Lege es als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
from datetime import date

heute = date(2026, 11, 1)
pflichten = [
    {"was": "Gewerbeanmeldung",         "frist": date(2026, 11, 30), "owner": "CEO",  "erledigt": False},
    {"was": "Datenschutzerklaerung",    "frist": date(2026, 10, 15), "owner": "CTO",  "erledigt": False},
    {"was": "Versicherungsnachweis",    "frist": date(2027, 1, 31),  "owner": "COO",  "erledigt": False},
    {"was": "Firmenbuch-Eintragung",    "frist": date(2026, 10, 1),  "owner": "CEO",  "erledigt": True},
]
for p in sorted(pflichten, key=lambda x: x["frist"]):
    if p["erledigt"]:
        status = "ok"
    else:
        tage = (p["frist"] - heute).days
        status = "UEBERFAELLIG" if tage < 0 else f"in {tage} Tagen"
    print(f"{p['was']:26s} {p['owner']:4s} {status}")
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Firmenbuch-Eintragung      CEO  ok
Datenschutzerklaerung      CTO  UEBERFAELLIG
Gewerbeanmeldung           CEO  in 29 Tagen
Versicherungsnachweis      COO  in 91 Tagen
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe7.py <<'PYEOF'

from datetime import date, timedelta
heute = date(2026, 11, 1)
for p in pflichten:
    if not p["erledigt"] and heute <= p["frist"] <= heute + timedelta(days=30):
        print(p["was"], p["frist"])
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Firmenbuch-Eintragung      CEO  ok
Datenschutzerklaerung      CTO  UEBERFAELLIG
Gewerbeanmeldung           CEO  in 29 Tagen
Versicherungsnachweis      COO  in 91 Tagen
Gewerbeanmeldung 2026-11-30
```

### Aufgabe 8: Basisprogramm aus Lerneinheit 2.3

Das Programm steht im Skript in Lerneinheit 2.3. Lege es als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
schritte = {
    # name: (Dauer in Tagen, Voraussetzungen)
    "Firmenwortlaut pruefen": (2, []),
    "Gesellschaftsvertrag":   (5, ["Firmenwortlaut pruefen"]),
    "Beurkundung":            (2, ["Gesellschaftsvertrag"]),
    "Konto fuer Einzahlung":  (7, []),
    "Einzahlung + Bestaetigung": (2, ["Konto fuer Einzahlung", "Beurkundung"]),
    "Firmenbuchantrag":       (10, ["Einzahlung + Bestaetigung"]),
    "Steuer/SV-Anmeldung":    (5, ["Firmenbuchantrag"]),
}
ende = {}
def fertig(name):
    if name not in ende:
        dauer, vor = schritte[name]
        start = max((fertig(v) for v in vor), default=0)
        ende[name] = start + dauer
    return ende[name]

gesamt = max(fertig(n) for n in schritte)
print("Gesamtdauer (Tage):", gesamt)
for n, t in sorted(ende.items(), key=lambda x: x[1]):
    print(f"{t:3d}  {n}")
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Gesamtdauer (Tage): 26
  2  Firmenwortlaut pruefen
  7  Gesellschaftsvertrag
  7  Konto fuer Einzahlung
  9  Beurkundung
 11  Einzahlung + Bestaetigung
 21  Firmenbuchantrag
 26  Steuer/SV-Anmeldung
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst). Hinweis: die Funktion wird neu definiert, daher die Ergebnisse leeren.

```bash
cat >> aufgabe8.py <<'PYEOF'

ende = {}   # die Funktion wird neu definiert, daher die Ergebnisse leeren
vorgaenger = {}
def fertig(name):
    if name not in ende:
        dauer, vor = schritte[name]
        start, v_best = 0, None
        for v in vor:
            if fertig(v) > start:
                start, v_best = fertig(v), v
        ende[name] = start + dauer
        vorgaenger[name] = v_best
    return ende[name]

gesamt = max(fertig(n) for n in schritte)
aktuell = max(ende, key=ende.get)
pfad = []
while aktuell:
    pfad.append(aktuell)
    aktuell = vorgaenger[aktuell]
print(" -> ".join(reversed(pfad)))
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Gesamtdauer (Tage): 26
  2  Firmenwortlaut pruefen
  7  Gesellschaftsvertrag
  7  Konto fuer Einzahlung
  9  Beurkundung
 11  Einzahlung + Bestaetigung
 21  Firmenbuchantrag
 26  Steuer/SV-Anmeldung
Firmenwortlaut pruefen -> Gesellschaftsvertrag -> Beurkundung -> Einzahlung + Bestaetigung -> Firmenbuchantrag -> Steuer/SV-Anmeldung
```

### Aufräumen

```bash
cd ~ && rm -rf ug02 && echo entfernt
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

1. Erkläre den Unterschied zwischen unbeschränkter und beschränkter Haftung und nenne je eine passende Rechtsform.
2. Was bedeutet „Reverse Charge“, und in welchem Fall wird es bei Dienstleistungen an EU-Kunden angewendet?
3. Welcher Unterschied besteht zwischen dem Sitz im Register und dem Ort der tatsächlichen Geschäftsleitung?
4. Zwei Gründer planen eine GmbH in Österreich und haben 8.000 EUR. Welche Mindestbareinzahlung gilt laut Nachrecherche, und wie könnte das Stammkapital aufgebracht werden?
5. Ein Gründerteam teilt Anteile 33/33/34 ohne Vesting. Nach 4 Monaten verlässt eine Person das Team. Beschreibe die Folgen und formuliere eine Verbesserung.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Eine mögliche Lösung:



Die Ausgabe lautet für 40 Prozent Anteil: 6 Monate: 0,0 und 0,0 (die Cliff greift, der Bonus wirkt nur auf Verdientes); 18 Monate: 15,0 und 18,75; 36 Monate: 30,0 und 37,5. Das Beispiel zeigt eine mögliche Vertragsgestaltung; die Höhe des Bonus ist reine Verhandlungssache.

**Aufgabe 7:** Mit dem Datumsmodul:



Ergebnis: Nur die Gewerbeanmeldung (30. 11. 2026) liegt im Fenster; die Datenschutzerklärung ist bereits überfällig, der Versicherungsnachweis noch zu weit weg.

**Aufgabe 8:** Man merkt sich für jeden Schritt den Vorgänger, der das späteste Ende hat, und geht vom letzten Schritt zurück:



Der kritische Pfad lautet: Firmenwortlaut prüfen, Gesellschaftsvertrag, Beurkundung, Einzahlung und Bestätigung, Firmenbuchantrag, Steuer/SV-Anmeldung (26 Tage). Das Konto (7 Tage) läuft parallel und liegt nicht auf dem kritischen Pfad, verzögert die Einzahlung aber nur, wenn es länger als 9 Tage dauert.

**Kontrollfrage zu Aufgabe 1:** Bei unbeschränkter Haftung (Einzelunternehmen) haftet die Person mit dem gesamten Privatvermögen, bei beschränkter Haftung (GmbH) grundsätzlich nur die Gesellschaft mit ihrem Vermögen und die Gesellschafter höchstens mit ihrer Einlage. Wichtig: Persönliche Haftung kann trotzdem entstehen, zum Beispiel durch Bürgschaften oder grobe Pflichtverletzungen.

**Kontrollfrage zu Aufgabe 2:** Reverse Charge heißt, dass die Steuerschuld auf den Leistungsempfänger übergeht. Bei Dienstleistungen an Unternehmen in einem anderen EU-Staat (B2B) mit gültiger UID stellt der Anbieter die Rechnung ohne Umsatzsteuer aus und weist auf den Übergang der Steuerschuld hin. Der Kunde meldet die Steuer in seinem Land an.

**Kontrollfrage zu Aufgabe 3:** Der Sitz ist der im Register eingetragene Ort, die tatsächliche Geschäftsleitung der Ort, an dem die wesentlichen Entscheidungen getroffen werden. Steuerrechtlich zählt oft die tatsächliche Leitung; ein Auslandssitz allein ändert die Besteuerung der Person im Inland nicht automatisch.

**Kontrollfrage zu Aufgabe 4:** Laut Nachrecherche gilt seit 2024 ein Mindeststammkapital von 10.000 EUR, davon mindestens 5.000 EUR bar. Mit 8.000 EUR sind die 5.000 bar abgedeckt, für das Stammkapital fehlen 2.000 EUR. Möglichkeiten: weitere Bareinlage, Sacheinlage (zum Beispiel Ausrüstung, mit nachvollziehbarer Bewertung) oder die Gründung mit einem Teil der Stammeinlage erst später fällig zu stellen, soweit nach geltendem Recht zulässig. Die Details sind mit Notar oder Beratung zu klären.

**Kontrollfrage zu Aufgabe 5:** Ohne Vesting behält die Person 33 % (oder 34 %) der Firma, obwohl sie kaum beigetragen hat; die Verbleibenden tragen die Arbeit, haben aber nur noch zwei Drittel der Anteile und sind in Verhandlungen mit Investoren benachteiligt. Verbesserung: Vesting über vier Jahre mit einem Jahr Cliff, Rückkaufsrecht zu einem niedrigen Preis für nicht verdiente Anteile und Good-/Bad-Leaver-Klauseln.

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 02, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
