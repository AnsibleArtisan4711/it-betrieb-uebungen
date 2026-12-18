# Übung Modul 01: EU-Tech-Gründung, Strategie und Marktvalidierung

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 01.

## Hintergrund

Bevor ein Team Geld in ein Produkt steckt, prüft es, ob das Problem real und der Markt groß genug ist. Marktgrößen werden **bottom-up** gerechnet (erreichbare Kunden mal Jahrespreis) und in TAM, SAM und SOM gestuft. Bewertungen von Interessenten (Lead-Scoring) und Kohortenauswertungen sind Rechenverfahren, die du hier an erfundenen Zahlen nachvollziehst.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug01`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Erweitere das Programm aus Lerneinheit 1.2 um Spanien (200.000 Betriebe, 40 % digital, Erreichbarkeit 0,1). Wie ändern sich SAM und SOM?

### Aufgabe 7 (praktisch)

Ändere das Beispiel aus 1.6 so, dass Leads mit weniger als 50 Punkten als „kalt“ markiert werden, und gib eine Liste der kalten Leads aus.

### Aufgabe 8 (schwer/praktisch)

Schreibe ein Python-Skript, das aus der Kohortentabelle in 1.7 für jede Kohorte die Woche mit dem größten Absturz bestimmt und ausgibt.

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 8 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug01 && cd ~/ug01 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/01/ug01
```

### Aufgabe 6: Basisprogramm aus Lerneinheit 1.2

Das Programm steht im Skript in Lerneinheit 1.2. Lege es als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
laender = {
    # Land: (Zielbetriebe, Anteil digital kaufend, Erreichbarkeit mit Produkt)
    "AT": (60000, 0.55, 1.0),   # Heimatmarkt, Sprache vorhanden
    "DE": (500000, 0.50, 1.0),  # gleiche Sprache
    "FR": (400000, 0.45, 0.2),  # Produkt noch nicht lokalisiert
}
jahrespreis = 588          # 49 EUR pro Monat
marktanteil_3j = 0.02      # realistisches Ziel nach drei Jahren

tam = sam = 0
for land, (betriebe, digital, erreichbar) in laender.items():
    tam_land = betriebe * jahrespreis
    sam_land = betriebe * digital * erreichbar * jahrespreis
    tam += tam_land
    sam += sam_land
    print(f"{land}: TAM {tam_land/1e6:7.1f} Mio  SAM {sam_land/1e6:7.1f} Mio")

som = sam * marktanteil_3j
print(f"Summe TAM {tam/1e6:.1f} Mio, SAM {sam/1e6:.1f} Mio, SOM {som/1e6:.1f} Mio EUR")
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
AT: TAM    35.3 Mio  SAM    19.4 Mio
DE: TAM   294.0 Mio  SAM   147.0 Mio
FR: TAM   235.2 Mio  SAM    21.2 Mio
Summe TAM 564.5 Mio, SAM 187.6 Mio, SOM 3.8 Mio EUR
```

Für Spanien kommt eine Zeile im Wörterbuch dazu (`sed` fügt sie hinter der Zeile mit `"FR"` ein).

```bash
sed -i '/"FR"/a\    "ES": (200000, 0.40, 0.1),' aufgabe6.py
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
AT: TAM    35.3 Mio  SAM    19.4 Mio
DE: TAM   294.0 Mio  SAM   147.0 Mio
FR: TAM   235.2 Mio  SAM    21.2 Mio
ES: TAM   117.6 Mio  SAM     4.7 Mio
Summe TAM 682.1 Mio, SAM 192.3 Mio, SOM 3.8 Mio EUR
```

### Aufgabe 7: Basisprogramm aus Lerneinheit 1.6

Das Programm steht im Skript in Lerneinheit 1.6. Lege es als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
def icp_score(lead: dict) -> int:
    punkte = 0
    if lead["branche"] in {"Elektro", "Sanitaer", "Tischlerei"}:
        punkte += 30
    if 3 <= lead["mitarbeiter"] <= 15:
        punkte += 25
    if lead["land"] in {"AT", "DE"}:
        punkte += 15
    if lead["ausloeser"]:          # z. B. Wachstum, Wechsel
        punkte += 20
    if lead["hat_notloesung"]:     # baut sich Excel-Vorlagen selbst
        punkte += 10
    return punkte

leads = [
    {"name": "Meier GmbH", "branche": "Elektro", "mitarbeiter": 9,
     "land": "AT", "ausloeser": True, "hat_notloesung": True},
    {"name": "Konzern AG", "branche": "Bau", "mitarbeiter": 4000,
     "land": "DE", "ausloeser": False, "hat_notloesung": False},
]
for l in sorted(leads, key=icp_score, reverse=True):
    print(l["name"], icp_score(l))
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Meier GmbH 100
Konzern AG 15
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe7.py <<'PYEOF'

kalt = [l["name"] for l in leads if icp_score(l) < 50]
print("Kalte Leads:", kalt)
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Meier GmbH 100
Konzern AG 15
Kalte Leads: ['Konzern AG']
```

### Aufgabe 8: Basisprogramm aus Lerneinheit 1.7

Das Programm steht im Skript in Lerneinheit 1.7. Lege es als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
kohorten = {
    # Startwoche: [aktiv in Woche 0, 1, 2, 3, 4]
    "KW01": [40, 22, 16, 15, 14],
    "KW02": [55, 30, 20, 17, 16],
    "KW03": [50, 18, 9, 6, 4],
}
for name, werte in kohorten.items():
    start = werte[0]
    rate = [round(100 * w / start) for w in werte]
    print(name, rate, "% | Woche-4-Retention:", rate[-1], "%")
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
KW01 [100, 55, 40, 38, 35] % | Woche-4-Retention: 35 %
KW02 [100, 55, 36, 31, 29] % | Woche-4-Retention: 29 %
KW03 [100, 36, 18, 12, 8] % | Woche-4-Retention: 8 %
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe8.py <<'PYEOF'

for name, werte in kohorten.items():
    verluste = [(werte[i] - werte[i+1], i+1) for i in range(len(werte)-1)]
    groesster, woche = max(verluste)
    print(name, "groesster Verlust:", groesster, "Nutzer in Woche", woche)
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
KW01 [100, 55, 40, 38, 35] % | Woche-4-Retention: 35 %
KW02 [100, 55, 36, 31, 29] % | Woche-4-Retention: 29 %
KW03 [100, 36, 18, 12, 8] % | Woche-4-Retention: 8 %
KW01 groesster Verlust: 18 Nutzer in Woche 1
KW02 groesster Verlust: 25 Nutzer in Woche 1
KW03 groesster Verlust: 32 Nutzer in Woche 1
```

### Aufräumen

```bash
cd ~ && rm -rf ug01 && echo entfernt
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

1. Erkläre in eigenen Worten den Unterschied zwischen Problem-Solution-Fit und Product-Market-Fit.
2. Formuliere die Aussage „Viele Cafés haben Probleme mit dem Einkauf“ zu einer messbaren Hypothese um (Zielgruppe, Schmerz, Kennzahl, Schwelle).
3. Nenne je ein Beispiel für direkte Wettbewerber, indirekte Wettbewerber und Substitute für ein Online-Buchhaltungstool.
4. Ein Team behauptet: „Unser Markt ist 40 Milliarden Euro, wir brauchen nur 0,5 %.“ Warum überzeugt das kaum, und wie sähe eine Bottom-up-Rechnung aus?
5. Schreibe fünf Interviewfragen zu einem Problem deiner Wahl, die sich auf vergangenes Verhalten beziehen, und nenne zwei Suggestivfragen, die du vermeidest.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Im Wörterbuch ergänzen: `"ES": (200000, 0.40, 0.1)`. TAM Spanien: 200 000 × 588 = 117,6 Mio. SAM: 200 000 × 0,4 × 0,1 × 588 = 4,7 Mio. Der SAM steigt gegenüber vorher nur um 4,7 Mio, der SOM bei 2 % um etwa 0,09 Mio. Das zeigt: Ohne Lokalisierung bringt ein neuer Markt kaum Nutzen.

**Aufgabe 7:** Nach der Berechnung ergänzen:



Die Listenbildung filtert alle Leads, deren Punktzahl unter 50 liegt; im Beispiel ist das der Konzern mit 15 Punkten.

**Aufgabe 8:** Mögliche Lösung:



Pro Kohorte wird die Differenz zwischen aufeinanderfolgenden Wochen gebildet; `max` liefert das größte Paar aus Verlust und Woche. Für KW01 ist es der Absturz von Woche 0 auf 1 (18 Nutzer), für KW02 ebenfalls (25) und für KW03 auch (32). Das passt zur Erfahrung: Die meisten Nutzer gehen in der ersten Woche verloren, deshalb ist die Aktivierung der wichtigste Hebel.

**Kontrollfrage zu Aufgabe 1:** Problem-Solution-Fit heißt, dass ein bestätigtes Problem durch einen passenden Lösungsansatz adressiert wird; belegt wird er mit Interviews und Tests. Product-Market-Fit kommt später: Das fertige Produkt wird von einem Markt in nennenswertem Umfang genutzt, gekauft und weiterempfohlen. Der erste Fit ist die Voraussetzung, der zweite die Folge.

**Kontrollfrage zu Aufgabe 2:** Beispiel: „Cafés mit 5 bis 20 Beschäftigten in Wien verlieren mindestens 4 Stunden pro Woche mit Bestellungen bei Lieferanten (Kennzahl: Stunden pro Woche, Schwelle 4).“ Entscheidend ist, dass Zielgruppe, Schmerz, Kennzahl und Schwelle vorkommen.

**Kontrollfrage zu Aufgabe 3:** Direkt: andere Online-Buchhaltungssoftware. Indirekt: ein Steuerberatungsbüro, das die Buchhaltung als Dienstleistung übernimmt. Substitut: Excel-Tabelle und Belegordner oder schlicht „Beleg-Stapel“ bis zum Jahresende.

**Kontrollfrage zu Aufgabe 4:** Die Rechnung ist top-down und enthält keine Aussage darüber, wer tatsächlich kaufen kann oder will. Besser: Anzahl erreichbarer Kunden (je Land und Segment) mal Jahrespreis, mit Abschlägen für Sprache und Regulierung, zum Schluss ein realistischer Marktanteil nach drei Jahren. Die Annahmen sind dann einzeln diskutierbar.

**Kontrollfrage zu Aufgabe 5:** Beispiele: „Erzählen Sie von Ihrer letzten Bestellung beim Lieferanten.“ „Wie lange hat sie gedauert?“ „Welche Hilfsmittel nutzen Sie dafür?“ „Was haben Sie in den letzten 12 Monaten unternommen, um das zu verbessern?“ „Was hat das gekostet?“ Zu vermeidende Suggestivfragen: „Stört es Sie nicht auch, dass Bestellungen so lange dauern?“ und „Würden Sie ein Tool nutzen, das das automatisch macht?“

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 01, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
