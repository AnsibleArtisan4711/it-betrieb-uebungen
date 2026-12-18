# Übung Modul 07: Finanzen, Buchhaltung, Steuern und Controlling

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 07.

## Hintergrund

Gewinn und Kassenstand sind nicht dasselbe. Buchungen müssen im Soll und im Haben übereinstimmen, Rechnungen mit mehreren Steuersätzen werden je Satz zusammengefasst, und eine Finanzplanung zeigt, in welchem Monat die Kasse negativ wird. Die Beispiele sind keine Steuerberatung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug07`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Schreibe ein Programm, das eine Liste von Buchungen mit je getrenntem Soll- und Haben-Betrag prüft und Buchungen meldet, bei denen beide Beträge nicht übereinstimmen.

### Aufgabe 7 (praktisch)

Schreibe ein Programm, das eine Rechnung mit Positionen zu 20 und 10 Prozent Umsatzsteuer auswertet und Nettosumme und Steuer je Steuersatz sowie den Bruttobetrag ausgibt.

### Aufgabe 8 (schwer/praktisch)

Erweitere die Finanzplanung aus 7.1 um eine einmalige Investition von 30 000 Euro in Monat 4. In welchem Monat wird die Kasse erstmals negativ?

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 6 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug07 && cd ~/ug07 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/07/ug07
```

### Aufgabe 6

Lege das Programm als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
buchungen = [
    (1, "Einzahlung", "Bank", "Stammkapital", 35_000.00, 35_000.00),
    (2, "Kauf Laptop", "Betriebsausstattung", "Bank", 2_400.00, 2_040.00),
]
for nr, text, soll, haben, soll_betrag, haben_betrag in buchungen:
    if round(soll_betrag - haben_betrag, 2) != 0:
        print(f"Buchung {nr} ({text}): Soll {soll_betrag} != Haben {haben_betrag}, Differenz {soll_betrag - haben_betrag:.2f}")
    else:
        print(f"Buchung {nr} ({text}): ausgeglichen")
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Buchung 1 (Einzahlung): ausgeglichen
Buchung 2 (Kauf Laptop): Soll 2400.0 != Haben 2040.0, Differenz 360.00
```

### Aufgabe 7

Lege das Programm als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
positionen = [("Beratung", 1000.0, 0.20), ("Buch", 40.0, 0.10), ("Workshop", 600.0, 0.20)]
summe_netto, summe_ust = {}, {}
for text, netto, satz in positionen:
    summe_netto[satz] = summe_netto.get(satz, 0) + netto
    summe_ust[satz] = summe_ust.get(satz, 0) + round(netto * satz, 2)
for satz in sorted(summe_netto, reverse=True):
    print(f"Satz {satz:.0%}: netto {summe_netto[satz]:8.2f}  USt {summe_ust[satz]:7.2f}")
print("Brutto gesamt:", sum(summe_netto.values()) + sum(summe_ust.values()))
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Satz 20%: netto  1600.00  USt  320.00
Satz 10%: netto    40.00  USt    4.00
Brutto gesamt: 1964.0
```

### Aufgabe 8: Basisprogramm aus Lerneinheit 7.1

Das Programm steht im Skript in Lerneinheit 7.1. Lege es als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
start_kasse = 250_000
umsatz = 12_000          # Umsatz im Monat 1
wachstum = 0.08          # 8 % pro Monat
kosten_fix = 38_000      # Gehaelter, Miete, Werkzeuge
kosten_var_quote = 0.15  # Zahlungsgebuehren, Hosting je Umsatz-Euro

kasse = start_kasse
for monat in range(1, 25):
    var = umsatz * kosten_var_quote
    netto = umsatz - kosten_fix - var
    kasse += netto
    if monat in (1, 6, 12, 18) or kasse < 0:
        print(f"Monat {monat:2d}: Umsatz {umsatz:8.0f}  Cashflow {netto:9.0f}  Kasse {kasse:9.0f}")
    if kasse < 0:
        print(f"Kasse erstmals negativ in Monat {monat}")
        break
    umsatz *= 1 + wachstum

burn_heute = kosten_fix + 12_000 * kosten_var_quote - 12_000
print("Burn Monat 1:", round(burn_heute), "-> Runway ohne Wachstum:", round(start_kasse / burn_heute, 1), "Monate")
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Monat  1: Umsatz    12000  Cashflow    -27800  Kasse    222200
Monat  6: Umsatz    17632  Cashflow    -23013  Kasse     96826
Monat 12: Umsatz    27980  Cashflow    -14217  Kasse    -12433
Kasse erstmals negativ in Monat 12
Burn Monat 1: 27800 -> Runway ohne Wachstum: 9.0 Monate
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe8.py <<'PYEOF'

kasse, umsatz = 250_000, 12_000
for monat in range(1, 25):
    netto = umsatz - 38_000 - umsatz * 0.15
    kasse += netto
    if monat == 4:
        kasse -= 30_000
    if kasse < 0:
        print("Kasse erstmals negativ in Monat", monat, "Stand", round(kasse))
        break
    umsatz *= 1.08
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Monat  1: Umsatz    12000  Cashflow    -27800  Kasse    222200
Monat  6: Umsatz    17632  Cashflow    -23013  Kasse     96826
Monat 12: Umsatz    27980  Cashflow    -14217  Kasse    -12433
Kasse erstmals negativ in Monat 12
Burn Monat 1: 27800 -> Runway ohne Wachstum: 9.0 Monate
Kasse erstmals negativ in Monat 10 Stand -12237
```

### Aufräumen

```bash
cd ~ && rm -rf ug07 && echo entfernt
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

1. Erkläre den Unterschied zwischen Gewinn und Cashflow und gib ein Beispiel, in dem ein profitables Unternehmen zahlungsunfähig wird.
2. Ein Unternehmen kauft einen Laptop für 2 400 Euro auf Rechnung (noch nicht bezahlt). Auf welchen Konten wird im Soll und im Haben gebucht?
3. Ein Einzelunternehmer erzielt 58 000 Euro Nettoumsatz in einem Kalenderjahr. Ist er nach der Kleinunternehmerregelung (Grenze laut Q13) im selben Jahr noch befreit? Was gilt im Folgejahr?
4. Preis 79 Euro, variable Kosten 14 Euro, Fixkosten 26 000 Euro im Monat. Wie viele Kunden braucht das Unternehmen für den Break-even?
5. ARPA 60 Euro, Bruttomarge 75 Prozent, monatlicher Kunden-Churn 2 Prozent, CAC 900 Euro. Berechne LTV, LTV zu CAC und Payback-Zeit.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Mögliche Lösung:



Die Schleife entpackt jede Buchung und vergleicht die Beträge mit `round`, um Fließkomma-Rundungsfehler zu vermeiden. Buchung 2 hat Soll 2 400, Haben 2 040: Ein Zahlendreher, Differenz 360 Euro, wird erkannt.

**Aufgabe 7:** Mögliche Lösung:



Die Positionen werden nach Steuersatz zusammengefasst. Für 20 Prozent ergeben sich 1 600 Euro netto und 320 Euro Steuer, für 10 Prozent 40 Euro netto und 4 Euro Steuer. Brutto gesamt: 1 640 plus 324, also 1 964 Euro.

**Aufgabe 8:** Mögliche Lösung:



Mit der zusätzlichen Investition sinkt die Kasse früher unter null: in Monat 10 (Stand rund −12 237 Euro) statt in Monat 12. Die Investition kostet also etwa zwei Monate Runway, was man bei der Entscheidung bewusst abwägen muss.

**Kontrollfrage zu Aufgabe 1:** Der Gewinn ist die Differenz aus Erträgen und Aufwänden einer Periode, der Cashflow die tatsächliche Veränderung des Kontostands. Schreibt ein Unternehmen im Dezember Rechnungen über 100 000 Euro (Umsatz und Gewinn), zahlen die Kunden aber erst nach 60 bis 90 Tagen, während Gehälter und Miete sofort fließen, sinkt die Kasse trotz Gewinn und kann negativ werden.

**Kontrollfrage zu Aufgabe 2:** Soll: Betriebsausstattung 2 400 Euro, Haben: Verbindlichkeiten 2 400 Euro. Der Kauf erhöht das Vermögen und zugleich die Schulden; die Bank wird erst bei der Zahlung angesprochen (Soll: Verbindlichkeiten, Haben: Bank). Die Umsatzsteuer ist in dieser Aufgabe vernachlässigt.

**Kontrollfrage zu Aufgabe 3:** Im selben Jahr ja: Die Grenze liegt bei 55 000 Euro, aber die Toleranzgrenze von 10 Prozent (60 500 Euro) wird nicht überschritten, daher bleibt die Befreiung bis Jahresende. Im Folgejahr ist die Befreiung nicht mehr anwendbar, weil die Grenze überschritten wurde. Einzelheiten und Ausnahmen sind mit dem Steuerberater zu klären.

**Kontrollfrage zu Aufgabe 4:** Deckungsbeitrag 79 minus 14, also 65 Euro. Break-even: 26 000 geteilt durch 65, also genau 400 Kunden.

**Kontrollfrage zu Aufgabe 5:** LTV = 60 mal 0,75 geteilt durch 0,02 = 2 250 Euro. LTV zu CAC = 2 250 geteilt durch 900 = 2,5. Payback = 900 geteilt durch (60 mal 0,75) = 20 Monate. Das Verhältnis liegt unter dem Richtwert 3, und 20 Monate sind für ein Abo mit 2 Prozent Churn lang; hier lohnt es sich, CAC zu senken oder die Bindung zu verbessern.

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 07, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
