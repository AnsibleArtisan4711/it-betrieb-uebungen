# Übung Modul 11: Legal Operations, IP, Verträge und Risikomanagement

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 11.

## Hintergrund

Lizenzrichtlinien, Prüfintervalle von Policies und Risikoszenarien sind kleine Regelwerke, die sich in Programmen abbilden lassen. Bei Risiken rechnet man den erwarteten Schaden und vergleicht ihn mit den Kosten einer Versicherung. Die Beispiele sind keine Rechtsberatung.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug11`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Schreibe ein Programm, das für eine Komponentenliste die Lizenzrichtlinie prüft und Komponenten ohne Lizenz ausdrücklich ablehnt.

### Aufgabe 7 (praktisch)

Schreibe eine Funktion, die anhand von letztem Prüfdatum, Intervall in Monaten und heutigem Datum entscheidet, ob eine Policy überfällig ist, und teste sie.

### Aufgabe 8 (schwer/praktisch)

Berechne mit den Szenarien aus 11.6 die erwarteten Jahreskosten ohne und mit Versicherung (Prämie 4 800 Euro, Selbstbehalt 5 000 Euro, Deckung 200 000 Euro).

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 6 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug11 && cd ~/ug11 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/11/ug11
```

### Aufgabe 6

Lege das Programm als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
POLICY = {"MIT": "erlaubt", "Apache-2.0": "erlaubt", "GPL-3.0": "verboten"}
komponenten = [("lib-a", "MIT"), ("lib-b", "GPL-3.0"), ("lib-c", None)]
for name, lizenz in komponenten:
    if lizenz is None:
        print(name, "-> Lizenz unbekannt, nicht freigeben")
    else:
        print(name, "->", POLICY.get(lizenz, "pruefen"))
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
lib-a -> erlaubt
lib-b -> verboten
lib-c -> Lizenz unbekannt, nicht freigeben
```

### Aufgabe 7

Lege das Programm als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
from datetime import date
def ueberfaellig(letzte, intervall_monate, heute):
    vergangen = (heute.year - letzte.year) * 12 + heute.month - letzte.month
    return vergangen > intervall_monate
heute = date(2026, 11, 2)
print(ueberfaellig(date(2025, 9, 1), 12, heute), ueberfaellig(date(2025, 11, 1), 12, heute), ueberfaellig(date(2026, 5, 1), 6, heute))
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
True False False
```

### Aufgabe 8: Basisprogramm aus Lerneinheit 11.6

Das Programm steht im Skript in Lerneinheit 11.6. Lege es als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
szenarien = [
    # (Szenario, Wahrscheinlichkeit pro Jahr, Schaden in EUR)
    ("Ransomware",                       0.04, 250_000),
    ("Datenleck mit Meldepflicht",       0.05, 120_000),
    ("Fehler im Produkt, Kundenschaden", 0.03,  90_000),
    ("Ausfall > 3 Tage",                 0.08,  60_000),
]
erwartet = sum(p * s for _, p, s in szenarien)
print(f"Erwarteter Jahresschaden: {erwartet:,.0f} EUR")
for name, p, s in szenarien:
    print(f"  {name:36s} {p * s:8,.0f} EUR  ({p * s / erwartet:5.1%})")

praemie, selbstbehalt, deckung = 4_800, 5_000, 200_000
worst = 250_000
zahlung = min(max(worst - selbstbehalt, 0), deckung)
print(f"Worst Case {worst:,}: Versicherung zahlt {zahlung:,}, Firma traegt {worst - zahlung:,} plus Praemie {praemie:,}")
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Erwarteter Jahresschaden: 23,500 EUR
  Ransomware                             10,000 EUR  (42.6%)
  Datenleck mit Meldepflicht              6,000 EUR  (25.5%)
  Fehler im Produkt, Kundenschaden        2,700 EUR  (11.5%)
  Ausfall > 3 Tage                        4,800 EUR  (20.4%)
Worst Case 250,000: Versicherung zahlt 200,000, Firma traegt 50,000 plus Praemie 4,800
```

Jetzt kommt die Erweiterung. Sie wird an die Datei angehängt, das Programm läuft danach erneut (die Ausgabe des Basisprogramms erscheint wieder zuerst).

```bash
cat >> aufgabe8.py <<'PYEOF'

szenarien = [("Ransomware", 0.04, 250_000), ("Datenleck", 0.05, 120_000), ("Produktfehler", 0.03, 90_000), ("Ausfall", 0.08, 60_000)]
praemie, selbstbehalt, deckung = 4_800, 5_000, 200_000
ohne = sum(p * s for _, p, s in szenarien)
mit = praemie
for _, p, s in szenarien:
    gezahlt = min(max(s - selbstbehalt, 0), deckung)
    mit += p * (s - gezahlt)
print(f"Ohne Versicherung: {ohne:,.0f}   Mit Versicherung (inkl. Praemie): {mit:,.0f}")
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Erwarteter Jahresschaden: 23,500 EUR
  Ransomware                             10,000 EUR  (42.6%)
  Datenleck mit Meldepflicht              6,000 EUR  (25.5%)
  Fehler im Produkt, Kundenschaden        2,700 EUR  (11.5%)
  Ausfall > 3 Tage                        4,800 EUR  (20.4%)
Worst Case 250,000: Versicherung zahlt 200,000, Firma traegt 50,000 plus Praemie 4,800
Ohne Versicherung: 23,500   Mit Versicherung (inkl. Praemie): 7,600
```

### Aufräumen

```bash
cd ~ && rm -rf ug11 && echo entfernt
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

1. Erkläre den Unterschied zwischen einer permissiven und einer Copyleft-Lizenz und nenne je ein Beispiel.
2. Was ist ein Subprozessor, und wann muss ein Auftragsverarbeiter seine Kunden darüber informieren?
3. Ein Risiko hat Wahrscheinlichkeit 3 und Auswirkung 4. Welche Kennzahl und welche Stufe ergibt sich nach dem Schema aus 11.8?
4. Ein Kunde zahlt 3 000 Euro im Monat. Die SLA-Staffel lautet: ab 99,9 Prozent keine Gutschrift, ab 99,0 Prozent 10 Prozent, ab 95,0 Prozent 25 Prozent, darunter 50 Prozent. Wie hoch ist die Gutschrift bei 99,0 und bei 94,5 Prozent Verfügbarkeit?
5. Der Haftungsdeckel beträgt zwölf Monatsentgelte à 1 500 Euro; der Schaden beträgt 50 000 Euro. Wie viel ersetzt das Unternehmen?

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Mögliche Lösung:



Der Fall `None` wird vor dem Nachschlagen abgefangen. Unbekannte Lizenzen liefern über `get` den Standardwert „prüfen“.

**Aufgabe 7:** Mögliche Lösung:



Die Funktion vergleicht die vergangenen Monate mit dem Intervall. Das Beispiel von September 2025 ist mit 14 Monaten überfällig, November 2025 liegt mit genau 12 Monaten noch im Rahmen, und Mai 2026 bei Intervall 6 ebenfalls.

**Aufgabe 8:** Mögliche Lösung:



Ohne Versicherung betragen die erwarteten Jahreskosten 23 500 Euro, mit Versicherung 7 600 Euro (4 800 Euro Prämie plus erwartete Eigenanteile von 2 800 Euro). Der Vergleich ist stark vereinfacht: Er geht davon aus, dass alle Schäden gedeckt sind und die Wahrscheinlichkeiten stimmen, und beachtet keine Ausschlüsse; im Zweifel bestimmt die Policenbedingung.

**Kontrollfrage zu Aufgabe 1:** Permissive Lizenzen (zum Beispiel MIT, Apache 2.0) erlauben auch die Nutzung in geschlossener, kommerzieller Software und verlangen meist nur Namensnennung und Lizenztext. Copyleft-Lizenzen (zum Beispiel GPL) verlangen, dass abgeleitete Werke unter derselben Lizenz offengelegt werden; die AGPL erfasst zusätzlich Software, die nur über ein Netzwerk angeboten wird.

**Kontrollfrage zu Aufgabe 2:** Ein Subprozessor ist ein Dienstleister, den ein Auftragsverarbeiter für die Verarbeitung der Daten des Kunden einsetzt (zum Beispiel Cloud-Hosting). Der Auftragsverarbeiter benötigt die Genehmigung des Verantwortlichen und informiert über Änderungen, meist mit einer Frist, in der der Kunde widersprechen kann; die genaue Regelung steht in der AVV.

**Kontrollfrage zu Aufgabe 3:** 3 mal 4 = 12; das entspricht der Stufe „hoch“ (ab 10 hoch, ab 15 kritisch).

**Kontrollfrage zu Aufgabe 4:** Bei 99,0 Prozent gilt die Zeile „ab 99,0“: 10 Prozent von 3 000 Euro = 300 Euro. Bei 94,5 Prozent greift die letzte Zeile: 50 Prozent von 3 000 Euro = 1 500 Euro.

**Kontrollfrage zu Aufgabe 5:** Der Deckel beträgt 12 mal 1 500 Euro = 18 000 Euro. Das Unternehmen ersetzt höchstens 18 000 Euro; die übrigen 32 000 Euro bleiben beim Kunden, vorausgesetzt die Klausel ist wirksam.

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 11, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
