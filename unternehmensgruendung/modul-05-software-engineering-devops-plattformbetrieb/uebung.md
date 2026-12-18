# Übung Modul 05: Software Engineering, DevOps und Plattformbetrieb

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 05.

## Hintergrund

Qualität im Betrieb entsteht durch Regeln, die ein Programm prüfen kann: Ein einfacher **Linter** meldet Auffälligkeiten im Code, **Grenzwerttests** prüfen die Kanten einer Funktion, und aus Protokollen lassen sich Anfragezahl, Fehlerrate und die 95. Perzentile der Antwortzeit (**p95**) berechnen.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug05`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Erweitere den Linter aus 5.2 um eine Prüfung auf Funktionen mit mehr als fünf Parametern.

### Aufgabe 7 (praktisch)

Schreibe Grenzwerttests für eine Funktion `rabatt(menge)`: Menge unter 10 keinen Rabatt, ab 10 5 %, ab 50 10 %, negative Mengen sind ungültig.

### Aufgabe 8 (schwer/praktisch)

Schreibe ein Skript, das aus einer Liste von Log-Zeilen im Format `2026-10-01T12:00:03 GET /api/angebote 200 87ms` je Pfad Anfragezahl, Fehlerrate und p95 berechnet.

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 6 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug05 && cd ~/ug05 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/05/ug05
```

### Aufgabe 6: Basisprogramm aus Lerneinheit 5.2

Das Programm steht im Skript in Lerneinheit 5.2. Lege es als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
import ast

quelle = '''
def berechne(a, b):
    try:
        x = a / b
    except:
        pass
    return x

def lang():
''' + "    y = 1\n" * 45 + "    return y\n"

baum = ast.parse(quelle)
for knoten in ast.walk(baum):
    if isinstance(knoten, ast.FunctionDef):
        laenge = knoten.end_lineno - knoten.lineno + 1
        if ast.get_docstring(knoten) is None:
            print(f"Zeile {knoten.lineno}: {knoten.name}() ohne Docstring")
        if laenge > 40:
            print(f"Zeile {knoten.lineno}: {knoten.name}() zu lang ({laenge} Zeilen)")
    if isinstance(knoten, ast.ExceptHandler) and knoten.type is None:
        print(f"Zeile {knoten.lineno}: nacktes except verschluckt alle Fehler")
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Zeile 2: berechne() ohne Docstring
Zeile 9: lang() ohne Docstring
Zeile 9: lang() zu lang (47 Zeilen)
Zeile 5: nacktes except verschluckt alle Fehler
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe6.py <<'PYEOF'

    if isinstance(knoten, ast.FunctionDef):
        anzahl = len(knoten.args.args)
        if anzahl > 5:
            print(f"Zeile {knoten.lineno}: {knoten.name}() hat {anzahl} Parameter")
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Zeile 2: berechne() ohne Docstring
Zeile 9: lang() ohne Docstring
Zeile 9: lang() zu lang (47 Zeilen)
Zeile 5: nacktes except verschluckt alle Fehler
```

### Aufgabe 7

Lege das Programm als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
import unittest

def rabatt(menge):
    if menge < 0:
        raise ValueError("Menge negativ")
    return 0.10 if menge >= 50 else 0.05 if menge >= 10 else 0.0

class T(unittest.TestCase):
    def test_grenzen(self):
        for menge, erwartet in [(0, 0.0), (9, 0.0), (10, 0.05), (49, 0.05), (50, 0.10)]:
            with self.subTest(menge=menge):
                self.assertEqual(rabatt(menge), erwartet)
    def test_negativ(self):
        with self.assertRaises(ValueError):
            rabatt(-1)

unittest.main(argv=["x"], exit=False)
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
..
----------------------------------------------------------------------
Ran 2 tests in 0.000s

OK
```

### Aufgabe 8

Lege das Programm als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
from collections import defaultdict
from math import ceil

zeilen = """2026-10-01T12:00:03 GET /api/angebote 200 87ms
2026-10-01T12:00:04 GET /api/angebote 200 95ms
2026-10-01T12:00:05 GET /api/angebote 500 410ms
2026-10-01T12:00:06 GET /api/kunden 200 40ms
2026-10-01T12:00:07 GET /api/kunden 200 55ms""".splitlines()

je_pfad = defaultdict(list)
for z in zeilen:
    _, _, pfad, code, ms = z.split()
    je_pfad[pfad].append((int(code), int(ms.rstrip("ms"))))

for pfad, werte in je_pfad.items():
    zeiten = sorted(m for _, m in werte)
    p95 = zeiten[ceil(0.95 * len(zeiten)) - 1]
    fehler = sum(1 for c, _ in werte if c >= 500) / len(werte)
    print(f"{pfad}: {len(werte)} Anfragen, Fehlerrate {fehler:.0%}, p95 {p95} ms")
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
/api/angebote: 3 Anfragen, Fehlerrate 33%, p95 410 ms
/api/kunden: 2 Anfragen, Fehlerrate 0%, p95 55 ms
```

### Aufräumen

```bash
cd ~ && rm -rf ug05 && echo entfernt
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

1. Erkläre den Unterschied zwischen Continuous Delivery und Continuous Deployment.
2. Nenne die drei Datenarten der Observability und gib je ein Beispiel.
3. Warum verwendet man für Antwortzeiten Perzentile statt des Mittelwerts?
4. Ein Dienst hat ein SLO von 99,95 %. Wie viele Minuten Ausfall sind in einem 30-Tage-Monat erlaubt? Was passiert, wenn davon schon 15 Minuten verbraucht sind?
5. Beschreibe, warum ein „Eiscreme-Kegel“ an Tests (viele E2E, wenige Unit-Tests) problematisch ist, und wie du die Verteilung verbessern würdest.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Ergänzung in der Schleife:



Die Parameterliste steht im Knoten unter `args.args`; ihre Länge ist die Parameterzahl (ohne Sternchen-Parameter).

**Aufgabe 7:** Eine mögliche Lösung:



Die Fälle 9, 10, 49 und 50 liegen unmittelbar an den Grenzen; dort entstehen die typischen Vergleichsfehler.

**Aufgabe 8:** Mögliche Lösung:



Die Zeilen werden an Leerzeichen zerlegt, nach Pfad gruppiert und je Gruppe ausgewertet. Ausgabe: `/api/angebote`: 3 Anfragen, Fehlerrate 33 %, p95 410 ms; `/api/kunden`: 2 Anfragen, Fehlerrate 0 %, p95 55 ms.

**Kontrollfrage zu Aufgabe 1:** Bei Continuous Delivery ist jede geprüfte Änderung jederzeit auslieferbar, die Auslieferung in die Produktion wird aber per Entscheidung (zum Beispiel Knopfdruck oder Freigabe) ausgelöst. Bei Continuous Deployment wird jede Änderung, die die Pipeline besteht, automatisch in die Produktion ausgeliefert.

**Kontrollfrage zu Aufgabe 2:** Metriken (Fehlerrate pro Minute), Logs (Fehlermeldung zu einer einzelnen Zahlung), Traces (Weg einer Anfrage von der Web-Oberfläche über die API bis zur Datenbank mit Zeiten je Schritt).

**Kontrollfrage zu Aufgabe 3:** Der Mittelwert versteckt wenige sehr langsame Anfragen, die für einzelne Nutzer das Erlebnis bestimmen. Das 95. Perzentil zeigt, welche Zeit 95 % der Anfragen unterschreiten, und macht Ausreißer sichtbar.

**Kontrollfrage zu Aufgabe 4:** 43 200 · 0,0005 = 21,6 Minuten. Bei 15 verbrauchten Minuten bleiben 6,6 Minuten Budget; riskante Änderungen sollten pausieren, bis Stabilität wiederhergestellt ist.

**Kontrollfrage zu Aufgabe 5:** E2E-Tests sind langsam, instabil und schwer zu diagnostizieren. Mit vielen davon dauert jede Prüfung lange, Fehler lassen sich schwer lokalisieren, und das Team ignoriert zufällige Ausfälle. Besser: die Logik in Unit-Tests absichern, Zusammenspiel in Integrationstests, E2E nur für wenige kritische Pfade.

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 05, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
