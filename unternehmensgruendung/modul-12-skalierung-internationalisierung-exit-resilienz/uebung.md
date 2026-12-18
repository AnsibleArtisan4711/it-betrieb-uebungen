# Übung Modul 12: Skalierung, Internationalisierung, Exit und Resilienz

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 12.

## Hintergrund

Beim Wachstum und beim Verkauf geht es um Zahlen: Passt das Sicherungsintervall zum tolerierbaren Datenverlust (**RPO**)? Wie stark konzentriert sich der Umsatz auf wenige Kunden (**Herfindahl-Index**)? Und wie verteilt sich ein Kaufpreis nach Schulden, Kasse und Escrow auf die Beteiligten?

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug12`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Schreibe eine Funktion, die prüft, ob das Backup-Intervall eines Systems zum RPO passt, und wende sie auf drei Systeme an.

### Aufgabe 7 (praktisch)

Schreibe eine Funktion für den Herfindahl-Index (Summe der quadrierten Anteile) und teste sie mit mehreren Verteilungen.

### Aufgabe 8 (schwer/praktisch)

Ein Unternehmen wird für 12 Mio. Euro (Unternehmenswert) verkauft; Schulden 1 Mio., Kasse 0,5 Mio., Escrow 15 Prozent des Eigenkapitalwerts. Beteiligte: A 60 Prozent, B 30, C 10. Berechne die Auszahlung bei Closing und den Escrow-Anteil je Beteiligtem.

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 5 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug12 && cd ~/ug12 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/12/ug12
```

### Aufgabe 6

Lege das Programm als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
def backup_ok(intervall_h, rpo_h):
    return intervall_h <= rpo_h
for name, intervall, rpo in (("DB", 1, 1), ("Dateien", 24, 4), ("Wiki", 168, 24)):
    print(name, "OK" if backup_ok(intervall, rpo) else "Datenverlust groesser als erlaubt")
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
DB OK
Dateien Datenverlust groesser als erlaubt
Wiki Datenverlust groesser als erlaubt
```

### Aufgabe 7

Lege das Programm als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
def herfindahl(anteile):
    assert abs(sum(anteile) - 1) < 1e-9
    return sum(a * a for a in anteile)
print(round(herfindahl([0.5, 0.3, 0.2]), 3), round(herfindahl([0.25] * 4), 3), round(herfindahl([1.0]), 3))
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
0.38 0.25 1.0
```

### Aufgabe 8

Lege das Programm als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
kaufpreis, schulden, kasse, escrow_quote = 12_000_000, 1_000_000, 500_000, 0.15
equity = kaufpreis - schulden + kasse
escrow = equity * escrow_quote
closing = equity - escrow
inhaber = {"A": 0.60, "B": 0.30, "C": 0.10}
print(f"Equity {equity:,.0f}  Escrow {escrow:,.0f}  bei Closing {closing:,.0f}")
for n, a in inhaber.items():
    print(f"{n}: bei Closing {closing * a:,.0f}, Escrow-Anteil {escrow * a:,.0f}")
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Equity 11,500,000  Escrow 1,725,000  bei Closing 9,775,000
A: bei Closing 5,865,000, Escrow-Anteil 1,035,000
B: bei Closing 2,932,500, Escrow-Anteil 517,500
C: bei Closing 977,500, Escrow-Anteil 172,500
```

### Aufräumen

```bash
cd ~ && rm -rf ug12 && echo entfernt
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

1. Erkläre den Unterschied zwischen dem Modell „Land für Land“ und der „zentralen Plattform“ und nenne je einen Vorteil.
2. Was bedeuten RTO und RPO, und welches der beiden bestimmt das Sicherungsintervall?
3. Ein Unternehmen wächst um 30 Prozent und hat eine Marge von 5 Prozent. Wie hoch ist die Rule of 40, und wie ist sie einzuordnen?
4. Ein Verkaufsprozess hat die Phasen Erstgespräch 10 Tage, Sicherheitsprüfung 20 Tage, Rechtsprüfung 30 Tage und Beschaffung 25 Tage. Wie lang ist der Zyklus, und warum ist das für die Planung der Kasse wichtig?
5. Ein Unternehmen verbrennt 600 000 Euro und gewinnt 400 000 Euro neuen ARR. Berechne den Burn Multiple und interpretiere ihn.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Mögliche Lösung:



Die Funktion vergleicht Intervall und RPO. Die Datenbank (1 Stunde gegen 1 Stunde) ist in Ordnung, bei den Dateien (24 gegen 4 Stunden) und beim Wiki (168 gegen 24 Stunden) wäre der Datenverlust größer als erlaubt.

**Aufgabe 7:** Mögliche Lösung:



Drei Kanäle mit 50, 30 und 20 Prozent ergeben 0,38, vier gleich große Kanäle 0,25, und ein einziger Kanal den Maximalwert 1,0. Die `assert`-Zeile fängt Eingaben ab, deren Anteile nicht 1 ergeben.

**Aufgabe 8:** Mögliche Lösung:



Der Eigenkapitalwert beträgt 12 minus 1 plus 0,5 = 11,5 Mio. Euro, der Escrow 15 Prozent davon, also 1 725 000 Euro, und beim Closing fließen 9 775 000 Euro. A erhält davon 5 865 000 Euro (plus bis zu 1 035 000 Euro aus dem Escrow), B 2 932 500 Euro (plus 517 500 Euro), C 977 500 Euro (plus 172 500 Euro).

**Kontrollfrage zu Aufgabe 1:** Beim Modell „Land für Land“ betritt man Märkte nacheinander mit lokaler Ansprache; der Vorteil ist begrenztes Risiko und gezieltes Lernen. Bei der zentralen Plattform baut man eine gemeinsame Infrastruktur auf, die Länder mit geringen Zusatzkosten bedient; der Vorteil sind niedrige Grenzkosten ab mehreren Märkten.

**Kontrollfrage zu Aufgabe 2:** RTO ist die höchste tolerierbare Ausfallzeit, RPO der höchste tolerierbare Datenverlust (in Zeit). Das RPO bestimmt das Sicherungsintervall, weil bei längerem Intervall im Ernstfall mehr Daten verloren gehen als erlaubt.

**Kontrollfrage zu Aufgabe 3:** Rule of 40 = 30 plus 5 = 35. Das liegt unter der Faustregel von 40; das Unternehmen sollte entweder das Wachstum steigern oder die Marge verbessern, wobei beides je nach Phase abgewogen wird.

**Kontrollfrage zu Aufgabe 4:** 10 plus 20 plus 30 plus 25 = 85 Tage, knapp drei Monate. Für die Kasse bedeutet das, dass zwischen Aufnahme der Kosten (Vertrieb, Sicherheitsprüfung) und der ersten Zahlung viele Wochen liegen; diese Vorfinanzierung muss in Runway und Finanzplanung eingehen (Modul 07).

**Kontrollfrage zu Aufgabe 5:** Burn Multiple = 600 000 geteilt durch 400 000 = 1,5. Pro neuem Euro ARR werden 1,50 Euro Cash verbraucht. Je niedriger, desto effizienter; Werte um 1 oder darunter gelten als sehr gut, deutlich über 2 als kritisch (Faustwerte, abhängig von Phase und Branche).

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 12, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
