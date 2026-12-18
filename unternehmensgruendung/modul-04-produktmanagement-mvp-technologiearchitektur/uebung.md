# Übung Modul 04: Produktmanagement, MVP und Technologiearchitektur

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 04.

## Hintergrund

Ein MVP braucht eine klare Auswahl: Der Aufwand passt in die Kapazität, und Initiativen werden nach Wirkung und Sicherheit gereiht (**RICE**). Automatische Tests sichern ab, dass Kennzahlen richtig berechnet werden und dass Daten verschiedener Mandanten getrennt bleiben.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug04`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Passe das Programm aus 4.2 auf eine Kapazität von 25 Personentagen an. Was ändert sich, und wie sollte das Programm reagieren?

### Aufgabe 7 (praktisch)

Erweitere das RICE-Programm aus 4.9 so, dass Initiativen mit Sicherheit unter 0,6 als „erst validieren“ gekennzeichnet werden.

### Aufgabe 8 (schwer/praktisch)

Schreibe zwei `unittest`-Tests für `sus_score` (bestmögliche und schlechtestmögliche Antworten) und einen Test, der sicherstellt, dass `liste_richtig` aus 4.5 nur Angebote des angefragten Mandanten liefert.

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 8 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug04 && cd ~/ug04 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/04/ug04
```

### Aufgabe 6: Basisprogramm aus Lerneinheit 4.2

Das Programm steht im Skript in Lerneinheit 4.2. Lege es als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
features = [
    # (Name, Nutzen 1-10, Aufwand in Personentagen, muss_sein)
    ("Angebot aus Vorlage",      10, 12, True),
    ("PDF-Export",                8,  4, True),
    ("Materialdatenbank",         9, 15, True),
    ("Rechnung aus Angebot",      7,  6, False),
    ("Mobile App nativ",          6, 30, False),
    ("Statistik-Dashboard",       4, 10, False),
    ("Mehrsprachigkeit",          3,  8, False),
]
kapazitaet = 40
gewaehlt, rest = [], kapazitaet
for name, nutzen, aufwand, muss in features:
    if muss:
        gewaehlt.append(name); rest -= aufwand
print("Pflicht:", gewaehlt, "Rest:", rest)
kandidaten = sorted((f for f in features if not f[3]), key=lambda f: f[1] / f[2], reverse=True)
for name, nutzen, aufwand, _ in kandidaten:
    if aufwand <= rest:
        gewaehlt.append(name); rest -= aufwand
print("MVP:", gewaehlt, "Rest:", rest)
print("Nicht im MVP:", [f[0] for f in features if f[0] not in gewaehlt])
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Pflicht: ['Angebot aus Vorlage', 'PDF-Export', 'Materialdatenbank'] Rest: 9
MVP: ['Angebot aus Vorlage', 'PDF-Export', 'Materialdatenbank', 'Rechnung aus Angebot'] Rest: 3
Nicht im MVP: ['Mobile App nativ', 'Statistik-Dashboard', 'Mehrsprachigkeit']
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe6.py <<'PYEOF'

kapazitaet = 25
pflicht = sum(f[2] for f in features if f[3])
if pflicht > kapazitaet:
    print(f"Pflichtumfang {pflicht} Tage uebersteigt Kapazitaet {kapazitaet}:")
    print("Scope schneiden, Kapazitaet erhoehen oder Pflicht neu bewerten")
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Pflicht: ['Angebot aus Vorlage', 'PDF-Export', 'Materialdatenbank'] Rest: 9
MVP: ['Angebot aus Vorlage', 'PDF-Export', 'Materialdatenbank', 'Rechnung aus Angebot'] Rest: 3
Nicht im MVP: ['Mobile App nativ', 'Statistik-Dashboard', 'Mehrsprachigkeit']
Pflichtumfang 31 Tage uebersteigt Kapazitaet 25:
Scope schneiden, Kapazitaet erhoehen oder Pflicht neu bewerten
```

### Aufgabe 7: Basisprogramm aus Lerneinheit 4.9

Das Programm steht im Skript in Lerneinheit 4.9. Lege es als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
initiativen = [
    # (Name, Reichweite Kunden/Quartal, Wirkung 0.25-3, Sicherheit 0-1, Aufwand Personenmonate)
    ("Rechnung aus Angebot",  120, 2.0, 0.8, 2.0),
    ("Mehrsprachigkeit",       40, 1.0, 0.5, 3.0),
    ("Materialpreis-Import",  150, 3.0, 0.6, 4.0),
    ("Statistik-Dashboard",    60, 0.5, 0.9, 2.5),
]
def rice(r, w, s, a):
    return r * w * s / a
for name, r, w, s, a in sorted(initiativen, key=lambda i: rice(*i[1:]), reverse=True):
    print(f"RICE {rice(r, w, s, a):6.1f}  {name}")
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
RICE   96.0  Rechnung aus Angebot
RICE   67.5  Materialpreis-Import
RICE   10.8  Statistik-Dashboard
RICE    6.7  Mehrsprachigkeit
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe7.py <<'PYEOF'

for name, r, w, s, a in sorted(initiativen, key=lambda i: rice(*i[1:]), reverse=True):
    hinweis = "  <- erst validieren" if s < 0.6 else ""
    print(f"RICE {rice(r, w, s, a):6.1f}  {name}{hinweis}")
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
RICE   96.0  Rechnung aus Angebot
RICE   67.5  Materialpreis-Import
RICE   10.8  Statistik-Dashboard
RICE    6.7  Mehrsprachigkeit
RICE   96.0  Rechnung aus Angebot
RICE   67.5  Materialpreis-Import
RICE   10.8  Statistik-Dashboard
RICE    6.7  Mehrsprachigkeit  <- erst validieren
```

### Aufgabe 8: Basisprogramm aus Lerneinheit 4.5

Das Programm steht im Skript in Lerneinheit 4.5. Lege es als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
def sus_score(antworten):
    assert len(antworten) == 10
    summe = 0
    for i, a in enumerate(antworten, 1):
        summe += (a - 1) if i % 2 == 1 else (5 - a)
    return summe * 2.5

testpersonen = [
    [4, 2, 4, 1, 5, 2, 4, 2, 4, 2],
    [3, 3, 4, 2, 4, 3, 3, 2, 4, 3],
    [5, 1, 5, 1, 4, 1, 5, 1, 5, 1],
    [2, 4, 3, 3, 3, 4, 2, 4, 3, 4],
    [4, 2, 5, 2, 4, 2, 4, 1, 4, 2],
]
scores = [sus_score(t) for t in testpersonen]
print("SUS je Person:", scores)
print("Mittelwert:", round(sum(scores) / len(scores), 1))

aufgabe = {"Angebot anlegen": (5, 5), "Material suchen": (3, 5), "PDF senden": (4, 5)}
for name, (geschafft, gesamt) in aufgabe.items():
    print(f"{name:16s} Erfolgsquote {100*geschafft/gesamt:.0f} %")
import sqlite3
db = sqlite3.connect(":memory:")
db.executescript("""
CREATE TABLE angebot (id INTEGER PRIMARY KEY, mandant TEXT NOT NULL, titel TEXT, summe REAL);
INSERT INTO angebot (mandant, titel, summe) VALUES
 ('meier', 'Badsanierung', 8400), ('meier', 'Elektro Neubau', 12000),
 ('huber', 'Dachfenster', 3100);
""")

def liste_falsch(mandant):
    # FEHLER: Mandant wird nicht fuer den Filter benutzt
    return db.execute("SELECT titel FROM angebot").fetchall()

def liste_richtig(mandant):
    return db.execute("SELECT titel FROM angebot WHERE mandant = ?", (mandant,)).fetchall()

print("falsch (huber):", liste_falsch("huber"))
print("richtig (huber):", liste_richtig("huber"))
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
SUS je Person: [80.0, 62.5, 97.5, 35.0, 80.0]
Mittelwert: 71.0
Angebot anlegen  Erfolgsquote 100 %
Material suchen  Erfolgsquote 60 %
PDF senden       Erfolgsquote 80 %
falsch (huber): [('Badsanierung',), ('Elektro Neubau',), ('Dachfenster',)]
richtig (huber): [('Dachfenster',)]
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe8.py <<'PYEOF'

import unittest

class Pruefung(unittest.TestCase):
    def test_sus_bestwert(self):
        self.assertEqual(sus_score([5, 1] * 5), 100.0)

    def test_sus_schlechtester_wert(self):
        self.assertEqual(sus_score([1, 5] * 5), 0.0)

    def test_mandantentrennung(self):
        titel = [z[0] for z in liste_richtig("huber")]
        self.assertEqual(titel, ["Dachfenster"])

unittest.main(argv=["x"], exit=False, verbosity=2)
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
SUS je Person: [80.0, 62.5, 97.5, 35.0, 80.0]
Mittelwert: 71.0
Angebot anlegen  Erfolgsquote 100 %
Material suchen  Erfolgsquote 60 %
PDF senden       Erfolgsquote 80 %
falsch (huber): [('Badsanierung',), ('Elektro Neubau',), ('Dachfenster',)]
richtig (huber): [('Dachfenster',)]
test_mandantentrennung (__main__.Pruefung.test_mandantentrennung) ... ok
test_sus_bestwert (__main__.Pruefung.test_sus_bestwert) ... ok
test_sus_schlechtester_wert (__main__.Pruefung.test_sus_schlechtester_wert) ... ok

----------------------------------------------------------------------
Ran 3 tests in 0.000s

OK
```

### Aufräumen

```bash
cd ~ && rm -rf ug04 && echo entfernt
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

1. Erkläre den Unterschied zwischen einem MVP und einem Prototyp. Wann ist ein Concierge-MVP sinnvoll?
2. Formuliere zu der Story „Als Betriebsinhaberin möchte ich ein Angebot als PDF versenden, damit der Kunde es prüfen kann“ drei Akzeptanzkriterien im Muster Gegeben/Wenn/Dann.
3. Warum reicht in einer gemeinsamen Datenbank für mehrere Kunden eine Filterspalte nicht aus, wenn sie nur in der Anwendung gesetzt wird? Nenne zwei Alternativen zur Trennung.
4. Erkläre die Unterschiede zwischen IaaS, PaaS und SaaS an je einem Beispiel und nenne, welche Stufe ein Zwei-Personen-Team vorzugsweise wählt.
5. Ein Team besitzt eine Technical-Debt-Position mit 4 Stunden Zins pro Sprint und 60 Stunden Behebungsaufwand. Berechne den Payback. Würdest du sie tilgen? Begründe.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Mit `kapazitaet = 25` sind die Pflichtfunktionen (31 Tage) größer als die Kapazität; der Rest wird −6. Das Programm sollte das erkennen und melden, statt stillschweigend weiterzurechnen:



Die Ausgabe weist auf einen Konflikt hin, den das Team lösen muss, zum Beispiel indem es das Materialdatenbank-Feature (15 Tage) auf eine kleine Startliste reduziert.

**Aufgabe 7:** Ergänzung der Schleife:



Die Mehrsprachigkeit (Sicherheit 0,5) erhält den Hinweis; der Materialpreis-Import mit Sicherheit 0,6 gerade nicht, da die Bedingung „kleiner als 0,6“ lautet.

**Aufgabe 8:** Eine mögliche Lösung (mit den Funktionen und Daten aus 4.4 und 4.5 im selben Programm):



Die Tests zeigen auch, wie Fachregeln (Skala 0 bis 100) und Sicherheitsregeln (Mandantentrennung) als ausführbare Prüfungen festgehalten werden.

**Kontrollfrage zu Aufgabe 1:** Ein Prototyp dient dem Test von Bedienung und Idee, oft ohne echte Funktion. Ein MVP ist ein einsetzbares Produkt in kleinstem Umfang, mit dem echte Kunden echten Nutzen erleben und das echte Zahlungsbereitschaft zeigt. Ein Concierge-MVP erbringt die Leistung zunächst von Hand hinter einer einfachen Oberfläche; er ist sinnvoll, wenn unklar ist, ob das Ergebnis gewünscht wird, und die Automatisierung teuer wäre.

**Kontrollfrage zu Aufgabe 2:** Beispiele: (a) Gegeben ein vollständiges Angebot, wenn die Nutzerin „Als PDF senden“ wählt, dann erhält der Kunde eine E-Mail mit PDF-Anhang. (b) Gegeben ein Angebot ohne Kundenadresse, wenn sie senden will, dann erscheint ein Hinweis auf das fehlende Feld und es wird nichts versendet. (c) Gegeben ein versendetes Angebot, wenn sie die Liste öffnet, dann steht der Status „versendet“ mit Datum dort.

**Kontrollfrage zu Aufgabe 3:** Ein einzelner vergessener Filter genügt für ein Datenleck; die Trennung muss zentral erzwungen werden (zum Beispiel in einer Zugriffsschicht oder durch Zeilenrichtlinien der Datenbank). Alternativen: eigenes Schema oder eigene Datenbank pro Mandant, im Extremfall getrennte Umgebungen für Großkunden.

**Kontrollfrage zu Aufgabe 4:** IaaS: virtuelle Maschine bei einem Cloud-Anbieter, man verwaltet Betriebssystem und Software selbst. PaaS: verwaltete Plattform oder Datenbank, man liefert Code und Konfiguration. SaaS: fertige Anwendung wie ein E-Mail- oder Buchhaltungsdienst. Ein kleines Team wählt bevorzugt PaaS und SaaS, weil der Betriebsaufwand klein bleibt.

**Kontrollfrage zu Aufgabe 5:** Payback = 60/4 = 15 Sprints. Nach der Regel mit Horizont acht Sprints würde man sie nicht allein wegen der Zeit tilgen, wohl aber, wenn das Risiko hoch ist (zum Beispiel bei sicherheitsrelevantem Code) oder wenn der Zins mit wachsendem Team steigt. Die Entscheidung hängt also vom Risiko und vom erwarteten Wachstum ab.

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 04, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
