# Übung Modul 10: People, Organisation und Founder Operations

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 10.

## Hintergrund

Organisationsregeln lassen sich prüfen: Eine **RACI-Matrix** ist unvollständig, wenn bei einer Entscheidung niemand verantwortlich (R) ist. Der Fortschritt eines Key Results hängt von Start-, Ziel- und Istwert ab, und Vesting verteilt Beteiligungen über die Zeit.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug10`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Schreibe ein Programm, das in einer RACI-Matrix Entscheidungen findet, bei denen niemand *Responsible* (R) ist.

### Aufgabe 7 (praktisch)

Schreibe eine Funktion, die den Fortschritt eines Key Results aus Start-, Ziel- und Istwert berechnet und auf 0 bis 1 begrenzt; teste sie mit auf- und absteigenden Zielen.

### Aufgabe 8 (schwer/praktisch)

Verallgemeinere die Vesting-Funktion aus 10.5 auf beliebige Laufzeit und Cliff und prüfe sie an dem Beispiel aus Aufgabe 5.

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 6 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug10 && cd ~/ug10 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/10/ug10
```

### Aufgabe 6

Lege das Programm als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
matrix = {
    "Preisgestaltung": {"CEO": "A", "Sales": "R", "CTO": "C"},
    "Release-Freigabe": {"CTO": "A", "CEO": "I"},
}
for thema, rollen in matrix.items():
    ohne_r = "R" not in rollen.values()
    print(thema, "-> niemand fuehrt aus (kein R)" if ohne_r else "-> OK")
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Preisgestaltung -> OK
Release-Freigabe -> niemand fuehrt aus (kein R)
```

### Aufgabe 7

Lege das Programm als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
import math
def okr_score(start, ziel, ist):
    return max(0.0, min(1.0, (ist - start) / (ziel - start)))
print(round(okr_score(0, 50, 30), 2))        # aufsteigend
print(round(okr_score(10, 2, 4), 2))         # absteigend: Ziel unter Start
print(round(okr_score(0, 50, 80), 2))        # uebererfuellt wird bei 1,0 gekappt
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
0.6
0.75
1.0
```

### Aufgabe 8: Basisprogramm aus Lerneinheit 10.5

Das Programm steht im Skript in Lerneinheit 10.5. Lege es als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
pool_prozent = 0.10
gesamt_anteile = 10_000_000
pool = int(gesamt_anteile * pool_prozent)
plan = [("Senior Backend", 0.0100), ("Customer Success", 0.0040), ("CTO (Nachbesetzung)", 0.0300), ("Reserve spaeter", 0.0300)]
verteilt = 0
for name, anteil in plan:
    n = int(gesamt_anteile * anteil)
    verteilt += n
    print(f"{name:20s} {n:8,d} Optionen ({anteil:.2%})")
print(f"Pool {pool:,}  verplant {verteilt:,}  frei {pool - verteilt:,}")

def erdient(monate, gesamt, cliff=12, laufzeit=48):
    return 0 if monate < cliff else min(gesamt, gesamt * monate // laufzeit)
optionen, strike = 100_000, 0.40
for monate in (6, 12, 30, 48):
    e = erdient(monate, optionen)
    print(f"Monat {monate:2d}: erdient {e:7,d}  Ausuebungskosten {e * strike:10,.0f} EUR")
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Senior Backend        100,000 Optionen (1.00%)
Customer Success       40,000 Optionen (0.40%)
CTO (Nachbesetzung)   300,000 Optionen (3.00%)
Reserve spaeter       300,000 Optionen (3.00%)
Pool 1,000,000  verplant 740,000  frei 260,000
Monat  6: erdient       0  Ausuebungskosten          0 EUR
Monat 12: erdient  25,000  Ausuebungskosten     10,000 EUR
Monat 30: erdient  62,500  Ausuebungskosten     25,000 EUR
Monat 48: erdient 100,000  Ausuebungskosten     40,000 EUR
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe8.py <<'PYEOF'

def lineares_vesting(monate, gesamt, cliff, laufzeit):
    return 0 if monate < cliff else min(gesamt, gesamt * monate // laufzeit)
print(lineares_vesting(18, 6000, 12, 36), lineares_vesting(11, 6000, 12, 36), lineares_vesting(36, 6000, 12, 36))
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Senior Backend        100,000 Optionen (1.00%)
Customer Success       40,000 Optionen (0.40%)
CTO (Nachbesetzung)   300,000 Optionen (3.00%)
Reserve spaeter       300,000 Optionen (3.00%)
Pool 1,000,000  verplant 740,000  frei 260,000
Monat  6: erdient       0  Ausuebungskosten          0 EUR
Monat 12: erdient  25,000  Ausuebungskosten     10,000 EUR
Monat 30: erdient  62,500  Ausuebungskosten     25,000 EUR
Monat 48: erdient 100,000  Ausuebungskosten     40,000 EUR
3000 0 6000
```

### Aufräumen

```bash
cd ~ && rm -rf ug10 && echo entfernt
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

1. Erkläre den Unterschied zwischen *Responsible* und *Accountable* in einer RACI-Matrix und warum es genau ein A geben soll.
2. Nenne drei Vorteile strukturierter Interviews gegenüber freien Gesprächen.
3. Ein Pool von 10 Prozent soll bei 8 000 000 Anteilen reserviert werden. Wie viele Optionen sind das?
4. Eine Entwicklerin verdient 4 500 Euro brutto im Monat. Wie hoch sind die Monatskosten bei dem Faktor 1,28 aus Modul 07 (Annahme)?
5. 6 000 Optionen werden über drei Jahre mit einem Jahr Cliff erdient. Wie viele sind nach 11, 18 und 36 Monaten erdient?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Mögliche Lösung:



Das Programm prüft, ob in den Werten der Rollen ein `R` vorkommt. Bei der Preisgestaltung führt der Vertrieb aus (R), bei der Release-Freigabe fehlt ein Ausführender.

**Aufgabe 7:** Mögliche Lösung:



Im ersten Fall ist (30 minus 0) geteilt durch (50 minus 0) = 0,6. Im zweiten Fall sinkt das Ziel von 10 auf 2; mit Ist 4 ergibt sich (4 minus 10) geteilt durch (2 minus 10) = 0,75. Im dritten Fall wird die Übererfüllung auf 1,0 begrenzt.

**Aufgabe 8:** Mögliche Lösung:



Die Funktion gibt für 18 Monate 3 000, für 11 Monate 0 und für 36 Monate 6 000 zurück, entsprechend Aufgabe 5. Wichtig ist die Ganzzahl-Division, damit keine halben Optionen entstehen, und die Begrenzung auf die Gesamtzahl.

**Kontrollfrage zu Aufgabe 1:** Responsible ist, wer die Aufgabe ausführt; Accountable ist, wer entscheidet und die Verantwortung für das Ergebnis trägt. Es soll genau ein A geben, weil bei zwei Entscheidern bei Meinungsverschiedenheit niemand das letzte Wort hat und bei keinem Entscheider niemand haftet; beides führt zu Stillstand oder Streit.

**Kontrollfrage zu Aufgabe 2:** Strukturierte Interviews sind vergleichbarer (gleiche Fragen), weniger anfällig für Sympathie und Bias (vorab festgelegte Kriterien, getrennte Bewertung) und besser nachvollziehbar (schriftliche Scorecard). Außerdem sind sie rechtlich leichter zu begründen.

**Kontrollfrage zu Aufgabe 3:** 8 000 000 mal 0,10 = 800 000 Optionen.

**Kontrollfrage zu Aufgabe 4:** 4 500 mal 1,28 = 5 760 Euro pro Monat. Der Faktor ist eine Annahme und hängt unter anderem vom Sozialversicherungssatz ab (Modul 07).

**Kontrollfrage zu Aufgabe 5:** Nach 11 Monaten sind es 0 (Cliff nicht erreicht), nach 18 Monaten 6 000 mal 18 geteilt durch 36 = 3 000, nach 36 Monaten alle 6 000.

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 10, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
