# Übung Modul 03: Geschäftsmodell, Pricing und Go-to-Market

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 03.

## Hintergrund

Preis und Vertriebsweg entscheiden, ob ein Geschäftsmodell trägt. Aus Zahlungsbereitschaften lässt sich ablesen, bei welchem Preis der Gewinn am höchsten ist; ein Vertriebspartner mit Marge verändert die Rechnung; und ein Test mit zwei Varianten braucht eine ausreichende Stichprobe, damit das Ergebnis nicht zufällig ist.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug03`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Erweitere das Programm aus 3.3 um eine dritte Auswertung: den Preis, bei dem mindestens die Hälfte der Befragten kauft.

### Aufgabe 7 (praktisch)

Schreibe eine Funktion, die für das Reseller-Modell aus 3.6 die Marge berechnet, ab der der Direktverkauf besser ist.

### Aufgabe 8 (schwer/praktisch)

Erweitere `z_test` um eine Funktion, die berechnet, wie viele Besucher pro Variante mindestens nötig sind, um einen Anstieg von 3 % auf 4 % bei 80 % Power und 5 % Signifikanzniveau zu erkennen (Näherungsformel).

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 7 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug03 && cd ~/ug03 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/03/ug03
```

### Aufgabe 6: Basisprogramm aus Lerneinheit 3.3

Das Programm steht im Skript in Lerneinheit 3.3. Lege es als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
wtp = [19, 29, 29, 39, 39, 49, 49, 49, 59, 79, 79, 99]   # EUR pro Monat
kosten_pro_kunde = 12                                      # variable Kosten pro Monat

ergebnis = []
for preis in sorted(set(wtp)):
    kunden = sum(1 for w in wtp if w >= preis)
    umsatz = preis * kunden
    gewinn = (preis - kosten_pro_kunde) * kunden
    ergebnis.append((preis, kunden, umsatz, gewinn))
    print(f"Preis {preis:3d}: {kunden:2d} Kunden, Umsatz {umsatz:4d}, Gewinn {gewinn:4d}")

print("Umsatzoptimal:", max(ergebnis, key=lambda r: r[2])[0])
print("Gewinnoptimal:", max(ergebnis, key=lambda r: r[3])[0])
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Preis  19: 12 Kunden, Umsatz  228, Gewinn   84
Preis  29: 11 Kunden, Umsatz  319, Gewinn  187
Preis  39:  9 Kunden, Umsatz  351, Gewinn  243
Preis  49:  7 Kunden, Umsatz  343, Gewinn  259
Preis  59:  4 Kunden, Umsatz  236, Gewinn  188
Preis  79:  3 Kunden, Umsatz  237, Gewinn  201
Preis  99:  1 Kunden, Umsatz   99, Gewinn   87
Umsatzoptimal: 39
Gewinnoptimal: 49
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe6.py <<'PYEOF'

mehrheit = sorted(wtp)[len(wtp) // 2]
print("Median-WTP:", mehrheit)
print("Hoechster Preis mit >= 50 % Kaeufern:",
      max(p for p, k, u, g in ergebnis if k >= len(wtp) / 2))
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Preis  19: 12 Kunden, Umsatz  228, Gewinn   84
Preis  29: 11 Kunden, Umsatz  319, Gewinn  187
Preis  39:  9 Kunden, Umsatz  351, Gewinn  243
Preis  49:  7 Kunden, Umsatz  343, Gewinn  259
Preis  59:  4 Kunden, Umsatz  236, Gewinn  188
Preis  79:  3 Kunden, Umsatz  237, Gewinn  201
Preis  99:  1 Kunden, Umsatz   99, Gewinn   87
Umsatzoptimal: 39
Gewinnoptimal: 49
Median-WTP: 49
Hoechster Preis mit >= 50 % Kaeufern: 49
```

### Aufgabe 7: Basisprogramm aus Lerneinheit 3.6

Das Programm steht im Skript in Lerneinheit 3.6. Lege es als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
def deal(listenpreis, marge_partner, cac, kosten_leistung):
    erloes = listenpreis * (1 - marge_partner)
    return round(erloes - cac - kosten_leistung, 2)

direkt  = deal(listenpreis=6000, marge_partner=0.00, cac=2400, kosten_leistung=900)
reseller = deal(listenpreis=6000, marge_partner=0.25, cac=300,  kosten_leistung=900)
print("Gewinn direkt  :", direkt)
print("Gewinn Reseller:", reseller)

# Wie viele Deals braucht ein Verkaeufer fuer 100000 EUR Gewinn?
for name, g in (("direkt", direkt), ("Reseller", reseller)):
    print(name, "->", round(100000 / g, 1), "Deals")
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Gewinn direkt  : 2700.0
Gewinn Reseller: 3300.0
direkt -> 37.0 Deals
Reseller -> 30.3 Deals
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe7.py <<'PYEOF'

def break_even_marge(listenpreis, cac_partner, kosten, gewinn_direkt):
    return 1 - (gewinn_direkt + cac_partner + kosten) / listenpreis

print(break_even_marge(6000, 300, 900, direkt))   # 0.35
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Gewinn direkt  : 2700.0
Gewinn Reseller: 3300.0
direkt -> 37.0 Deals
Reseller -> 30.3 Deals
0.35
```

### Aufgabe 8

Lege das Programm als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
def stichprobe(p1, p2, z_alpha=1.96, z_beta=0.84):
    var = p1 * (1 - p1) + p2 * (1 - p2)
    return round((z_alpha + z_beta) ** 2 * var / (p2 - p1) ** 2)

print(stichprobe(0.03, 0.04))
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
5292
```

### Aufräumen

```bash
cd ~ && rm -rf ug03 && echo entfernt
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

1. Erkläre den Unterschied zwischen Merkmal, Vorteil und Nutzen am Beispiel einer Buchhaltungssoftware.
2. Nenne die neun Bausteine des Business Model Canvas und ordne sie der „Kundenseite“ oder der „internen Seite“ zu.
3. Wann ist Usage-based Pricing sinnvoll, wann problematisch?
4. Ein SaaS hat ARPA 80 EUR, Bruttomarge 75 %, Churn 2 % pro Monat und CAC 900 EUR. Berechne LTV, LTV/CAC und Payback.
5. Begründe, warum ein Produkt mit ACV von 500 EUR nicht über Außendienstverkauf vertrieben werden sollte.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Ergänzung:



Die Liste `ergebnis` enthält Tupel aus Preis, Kunden, Umsatz und Gewinn. Bei zwölf Antworten kaufen bei 49 EUR sieben Befragte (58 %), bei 59 EUR nur vier (33 %); der höchste Preis mit mindestens der Hälfte der Käufer ist also 49 EUR.

**Aufgabe 7:** Der Direktgewinn beträgt 2.700 EUR. Gesucht ist die Marge m, bei der 6000(1-m) - 300 - 900 = 2700 gilt, also 1-m = 3900/6000 = 0,65 und m = 0,35. Als Code:



Bis zu 35 % Partnermarge ist der Reseller-Deal also profitabler als der Direktverkauf.

**Aufgabe 8:** Näherungsformel für zwei Anteile: $n \approx \frac{(z_{\alpha/2} + z_\beta)^2  (p_1(1-p_1) + p_2(1-p_2))}{(p_2 - p_1)^2}$ mit $z_{\alpha/2} = 1{,}96$ und $z_\beta = 0{,}84$.



Das Ergebnis liegt bei rund 5.300 Besuchern pro Variante. Das zeigt, wie viel Traffic kleine Effekte brauchen; für junge B2B-Firmen sind solche Tests oft nicht machbar, und qualitative Methoden sind die bessere Wahl.

**Kontrollfrage zu Aufgabe 1:** Merkmal: „Automatischer Bankabgleich“. Vorteil: „Buchungen werden Kontoauszügen automatisch zugeordnet“. Nutzen: „Die monatliche Buchhaltung dauert 2 statt 6 Stunden.“ Nur der Nutzen überzeugt Entscheider.

**Kontrollfrage zu Aufgabe 2:** Kundenseite: Kundensegmente, Wertangebot, Kanäle, Kundenbeziehungen, Einnahmeströme. Interne Seite: Schlüsselressourcen, Schlüsselaktivitäten, Schlüsselpartner, Kostenstruktur. (Das Wertangebot verbindet beide Seiten.)

**Kontrollfrage zu Aufgabe 3:** Sinnvoll, wenn der Nutzen mit der Menge wächst (zum Beispiel pro Rechnung oder pro Datenmenge) und Kunden niedrig einsteigen sollen. Problematisch, wenn Kunden Planungssicherheit brauchen oder die Rechnung schwer vorhersagbar ist; dann sind gedeckelte Pakete oder Mischmodelle (Grundgebühr plus Nutzung) besser.

**Kontrollfrage zu Aufgabe 4:** Lebensdauer 1/0,02 = 50 Monate. LTV = 80 · 0,75 · 50 = 3000 EUR. LTV/CAC = 3000/900 = 3,33. Payback = 900/(80 · 0,75) = 15 Monate. Das Verhältnis ist gut, der Payback mit 15 Monaten aber länger als die Faustregel von 12; Finanzierung und Liquidität müssen das tragen.

**Kontrollfrage zu Aufgabe 5:** Bei 500 EUR Jahresumsatz übersteigen die Kosten eines persönlichen Verkaufs (Gehalt, Reisen, Zeit) den Umsatz, selbst bei kurzem Verkaufszyklus. Selbstbedienung, Onboarding im Produkt und Partner sind wirtschaftlicher.

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 03, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
