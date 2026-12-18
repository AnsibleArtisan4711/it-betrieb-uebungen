# Übung Modul 08: Funding, Grants, Investor Readiness und Cap Table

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 08.

## Hintergrund

Bei Finanzierungsrunden werden aus Pre-Money-Bewertung und Investition neue Anteile berechnet; jede Runde verwässert die bestehenden Anteile. Ein Investor mit Liquidationspräferenz erhält je nach Exit-Wert etwas anderes als seinen Anteil. Die Beispiele sind keine Anlage- oder Rechtsberatung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug08`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Schreibe ein Programm, das für eine Cap Table mit den Anteilen A = 6 000 000, B = 3 000 000 und Pool = 1 000 000 eine Runde mit 9 Mio. Euro Pre-Money und 3 Mio. Euro Investition rechnet und die Prozentanteile nach der Runde ausgibt.

### Aufgabe 7 (praktisch)

Schreibe eine Funktion, die den Erlös eines Investors mit 1x nicht teilnehmender Präferenz berechnet (investiert 1 Mio. Euro, Anteil 15 Prozent) und gib sie für Exit-Werte von 500 000, 3 Mio. und 10 Mio. Euro aus.

### Aufgabe 8 (schwer/praktisch)

Passe die Funding-Roadmap aus 8.9 an: Der Burn steigt auf 60 000 Euro. Wann reicht die Kasse bis, und wann muss das Fundraising spätestens starten?

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 6 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug08 && cd ~/ug08 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/08/ug08
```

### Aufgabe 6

Lege das Programm als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
anteile = {"A": 6_000_000, "B": 3_000_000, "Pool": 1_000_000}
pre_money, investition = 9_000_000, 3_000_000
preis = pre_money / sum(anteile.values())
anteile["Investor"] = round(investition / preis)
gesamt = sum(anteile.values())
for name, n in anteile.items():
    print(f"{name:9s} {n:11,d} {n / gesamt:7.2%}")
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
A           6,000,000  45.00%
B           3,000,000  22.50%
Pool        1,000,000   7.50%
Investor    3,333,333  25.00%
```

### Aufgabe 7

Lege das Programm als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
def investor_erloes(exit_wert, investiert=1_000_000, anteil=0.15):
    return max(min(investiert, exit_wert), anteil * exit_wert)

for exit_wert in (500_000, 3_000_000, 10_000_000):
    print(f"Exit {exit_wert:>10,}: Investor {investor_erloes(exit_wert):>10,.0f}")
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Exit    500,000: Investor    500,000
Exit  3,000,000: Investor  1,000,000
Exit 10,000,000: Investor  1,500,000
```

### Aufgabe 8: Basisprogramm aus Lerneinheit 8.9

Das Programm steht im Skript in Lerneinheit 8.9. Lege es als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
from datetime import date

def monat_plus(d, n):
    m = d.month - 1 + n
    return date(d.year + m // 12, m % 12 + 1, 1)

heute = date(2026, 11, 1)
kasse, burn = 600_000, 50_000
meilensteine = [
    # (Name, Zieldatum, zusaetzliche Investitionen bis dahin)
    ("Pilotkunden gewonnen",          date(2027, 3, 1), 0),
    ("100 zahlende Kunden",           date(2027, 9, 1), 40_000),
    ("Skalierbarer Vertrieb",         date(2028, 6, 1), 150_000),
]
runway = kasse // burn
kasse_leer = monat_plus(heute, runway)
print(f"Kasse reicht bis {kasse_leer:%m/%Y} ({runway} Monate)")
fundraising_dauer, puffer = 6, 3
start = monat_plus(kasse_leer, -(fundraising_dauer + puffer))
print(f"Fundraising spaetestens starten: {start:%m/%Y}")
for name, wann, zusatz in meilensteine:
    monate = (wann.year - heute.year) * 12 + wann.month - heute.month
    bedarf = monate * burn + zusatz
    luecke = max(0, bedarf - kasse)
    status = "durch Kasse gedeckt" if luecke == 0 else f"Luecke {luecke:,} EUR"
    print(f"{name:24s} {wann:%m/%Y} ({monate:2d} Monate)  Bedarf {bedarf:>9,}  {status}")
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Kasse reicht bis 11/2027 (12 Monate)
Fundraising spaetestens starten: 02/2027
Pilotkunden gewonnen     03/2027 ( 4 Monate)  Bedarf   200,000  durch Kasse gedeckt
100 zahlende Kunden      09/2027 (10 Monate)  Bedarf   540,000  durch Kasse gedeckt
Skalierbarer Vertrieb    06/2028 (19 Monate)  Bedarf 1,100,000  Luecke 500,000 EUR
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe8.py <<'PYEOF'

from datetime import date

def monat_plus(d, n):
    m = d.month - 1 + n
    return date(d.year + m // 12, m % 12 + 1, 1)

heute = date(2026, 11, 1)
kasse, burn = 600_000, 60_000
runway = kasse // burn
leer = monat_plus(heute, runway)
start = monat_plus(leer, -(6 + 3))
print(f"Runway {runway} Monate, Kasse leer {leer:%m/%Y}, Fundraising-Start {start:%m/%Y}")
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Kasse reicht bis 11/2027 (12 Monate)
Fundraising spaetestens starten: 02/2027
Pilotkunden gewonnen     03/2027 ( 4 Monate)  Bedarf   200,000  durch Kasse gedeckt
100 zahlende Kunden      09/2027 (10 Monate)  Bedarf   540,000  durch Kasse gedeckt
Skalierbarer Vertrieb    06/2028 (19 Monate)  Bedarf 1,100,000  Luecke 500,000 EUR
Runway 10 Monate, Kasse leer 09/2027, Fundraising-Start 12/2026
```

### Aufräumen

```bash
cd ~ && rm -rf ug08 && echo entfernt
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

1. Nenne zwei Vorteile und zwei Nachteile von Bootstrapping gegenüber Risikokapital.
2. Ein Investor zahlt 500 000 Euro für 10 Prozent der Anteile. Wie hoch sind Post-Money- und Pre-Money-Bewertung?
3. Ein Gründer hat 4 800 Anteile mit vier Jahren Vesting und einem Jahr Cliff. Wie viele Anteile sind nach 18 Monaten erdient?
4. Ein Förderprojekt kostet 120 000 Euro, die Förderquote beträgt 40 Prozent bei einem Deckel von 60 000 Euro. Wie hoch sind Zuschuss und Eigenmittel?
5. Ein Gründer hält 60 Prozent. In der Seed-Runde werden 20 Prozent neue Anteile ausgegeben, in der Series A weitere 25 Prozent (jeweils bezogen auf die Anteile nach der Runde). Wie viel hält der Gründer danach?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Mögliche Lösung:



Der Preis je Anteil ist 9 Mio. geteilt durch 10 Mio. Anteile = 0,90 Euro; 3 Mio. Euro ergeben 3 333 333 neue Anteile. Nach der Runde halten A 45 Prozent, B 22,5 Prozent, der Pool 7,5 Prozent und der Investor 25 Prozent (3 Mio. geteilt durch 12 Mio. Post-Money).

**Aufgabe 7:** Mögliche Lösung:



Bei 500 000 Euro Exit erhält der Investor alles, weil der Erlös unter der Investition liegt. Bei 3 Mio. Euro bekommt er seine 1 Mio. zurück (15 Prozent wären nur 450 000 Euro), bei 10 Mio. Euro sind 15 Prozent mit 1,5 Mio. Euro höher als die Rückzahlung.

**Aufgabe 8:** Mögliche Lösung:



Bei 60 000 Euro Burn beträgt die Runway 10 Monate, das Geld ist im September 2027 aufgebraucht, und das Fundraising muss mit neun Monaten Vorlauf (sechs Monate Dauer plus drei Monate Puffer) im Dezember 2026 beginnen, also schon im nächsten Monat. Ein höherer Burn verkürzt die Runway nicht nur, er zieht den Fundraising-Start unmittelbar vor.

**Kontrollfrage zu Aufgabe 1:** Vorteile: Kontrolle und Anteile bleiben bei den Gründern; keine Renditeerwartung Dritter und kein Zwang zum schnellen Wachstum. Nachteile: Wachstum ist auf Einnahmen und eigene Mittel begrenzt; in schnellen Märkten kann das Tempo zu niedrig sein, und es fehlen Netzwerk und Erfahrung eines Investors.

**Kontrollfrage zu Aufgabe 2:** Post-Money = 500 000 geteilt durch 0,10 = 5 000 000 Euro. Pre-Money = Post-Money minus Investition = 4 500 000 Euro.

**Kontrollfrage zu Aufgabe 3:** Mit Cliff nach 12 Monaten und linearem Vesting über 48 Monate sind nach 18 Monaten 4 800 mal 18 geteilt durch 48 = 1 800 Anteile erdient.

**Kontrollfrage zu Aufgabe 4:** Die Quote ergibt 0,40 mal 120 000 = 48 000 Euro, das liegt unter dem Deckel von 60 000 Euro, daher ist der Zuschuss 48 000 Euro. Die Eigenmittel betragen 72 000 Euro (zuzüglich Vorfinanzierung bis zur Auszahlung, vgl. 8.2).

**Kontrollfrage zu Aufgabe 5:** Nach der Seed-Runde bleiben dem Gründer 0,60 mal 0,80 = 48 Prozent, nach der Series A 0,48 mal 0,75 = 36 Prozent.

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 08, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
