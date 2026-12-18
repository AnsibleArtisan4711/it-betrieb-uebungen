# Übung Modul 09: Vertrieb, Marketing, Customer Success und Wachstum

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

Python 3 (getestet mit der Version des Übungssystems), ein Texteditor oder die Shell. Skript Modul 09.

## Hintergrund

Ein Trichter zeigt, wo Interessenten verloren gehen: Aus den Zahlen je Stufe folgen Stufenquoten und eine Gesamtquote. Rabatt-Freigaben und Partnerprovisionen sind Regeln, die sich als Funktionen schreiben und mit Grenzwerten testen lassen.

## Grundbegriffe

| Begriff | Bedeutung |
|---|---|
| **Basisprogramm** | Programm aus dem Skript, das du unverändert ausführst |
| **Erweiterung** | Code, den du anhängst, um die Aufgabe zu lösen |
| **Ausgabe** | Ergebnis eines Laufs; Zahlen können bei dir abweichen, wenn du Eingaben änderst |

## Material

Arbeitsordner `~/ug09`; die Programme legst du mit den Befehlen der Schritte an.

## Aufgabe

### Aufgabe 6 (praktisch)

Schreibe ein Programm, das für die Stufen Lead 500, MQL 200, SQL 80, Abschluss 20 die Stufenquoten und die Gesamtquote ausgibt.

### Aufgabe 7 (praktisch)

Schreibe eine Funktion, die für einen Rabattsatz die niedrigste freigabeberechtigte Rolle zurückgibt (Vertrieb bis 10 Prozent, Teamleitung bis 20, Geschäftsführung bis 35) und bei höheren Werten `None`.

### Aufgabe 8 (schwer/praktisch)

Ein Partner erhält 20 Prozent Provision auf Umsätze bis 50 000 Euro und 25 Prozent auf den darüber liegenden Teil. Schreibe eine Funktion, die die Provision berechnet, und prüfe sie für 30 000, 50 000 und 120 000 Euro.

## Schritt für Schritt

*Erstellt am 18.12.2026. Programme im Container (Ubuntu 24.04, Python 3) ausgeführt; Ausgaben stammen aus diesem Lauf. Ausgeführt wurden 5 Codeblöcke dieser Übung, alle mit dem erwarteten Rückgabewert.*

### Vorbereitung

Du brauchst nur Python 3. Die Programme laufen im Arbeitsordner des Übungssystems; es werden keine Pakete installiert.

```bash
python3 --version
mkdir -p ~/ug09 && cd ~/ug09 && pwd
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Python 3.13.18
/tmp/lsw/09/ug09
```

### Aufgabe 6

Lege das Programm als `aufgabe6.py` an und führe es aus.

```bash
cat > aufgabe6.py <<'PYEOF'
stufen = [("Lead", 500), ("MQL", 200), ("SQL", 80), ("Abschluss", 20)]
for (n1, a), (n2, b) in zip(stufen, stufen[1:]):
    print(f"{n1} -> {n2}: {b / a:.0%}")
print("Gesamt:", f"{stufen[-1][1] / stufen[0][1]:.0%}")
PYEOF
python3 aufgabe6.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
Lead -> MQL: 40%
MQL -> SQL: 40%
SQL -> Abschluss: 25%
Gesamt: 4%
```

### Aufgabe 7

Lege das Programm als `aufgabe7.py` an und führe es aus.

```bash
cat > aufgabe7.py <<'PYEOF'
GRENZEN = {"vertrieb": 0.10, "teamleitung": 0.20, "geschaeftsfuehrung": 0.35}
def freigabe_noetig(rabatt):
    for rolle, grenze in GRENZEN.items():
        if rabatt <= grenze:
            return rolle
    return None
for r in (0.05, 0.12, 0.35, 0.40):
    print(f"{r:.0%}:", freigabe_noetig(r) or "nicht zulaessig")
PYEOF
python3 aufgabe7.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
5%: vertrieb
12%: teamleitung
35%: geschaeftsfuehrung
40%: nicht zulaessig
```

### Aufgabe 8

Lege das Programm als `aufgabe8.py` an und führe es aus.

```bash
cat > aufgabe8.py <<'PYEOF'
def provision(umsatz, grenze=50_000, satz_unten=0.20, satz_oben=0.25):
    unten = min(umsatz, grenze) * satz_unten
    oben = max(umsatz - grenze, 0) * satz_oben
    return unten + oben
for u in (30_000, 50_000, 120_000):
    print(u, provision(u))
PYEOF
python3 aufgabe8.py
```

*Ausgabe im Container* (Zahlen, Zeiten und Pfade können bei dir abweichen):

```text
30000 6000.0
50000 10000.0
120000 27500.0
```

### Aufräumen

```bash
cd ~ && rm -rf ug09 && echo entfernt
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

1. Erkläre den Unterschied zwischen Lead, MQL und SQL und warum die Übergangskriterien schriftlich definiert sein müssen.
2. Ein Kanal kostet 6 000 Euro und liefert 400 Leads, davon werden 6 Kunden. Berechne CPL und CAC.
3. Nenne drei Signale, die in einen Health Score einfließen können, und begründe eines davon.
4. Berechne die Pipeline Velocity für 30 Verkaufschancen, eine Gewinnrate von 20 Prozent, einen durchschnittlichen Auftragswert von 15 000 Euro und einen Zyklus von 60 Tagen. Welche Hebel gibt es?
5. Ein Experiment zeigt 5 Prozent gegen 6 Prozent Conversion bei je 300 Besuchern. Darf man daraus schließen, dass Variante B besser ist? Begründe.

## Musterlösung

<details>
<summary>Musterlösung anzeigen</summary>

**Aufgabe 6:** Mögliche Lösung:



Die Ausgabe zeigt 40 Prozent von Lead zu MQL, 40 Prozent von MQL zu SQL und 25 Prozent von SQL zu Abschluss; insgesamt 4 Prozent (20 von 500).

**Aufgabe 7:** Mögliche Lösung:



Das Wörterbuch bleibt in der Reihenfolge von klein nach groß; die erste passende Grenze bestimmt die Rolle. 5 Prozent darf der Vertrieb, 12 Prozent die Teamleitung, 35 Prozent die Geschäftsführung, 40 Prozent ist nicht zulässig.

**Aufgabe 8:** Mögliche Lösung:



Bis 50 000 Euro gelten 20 Prozent (6 000 und 10 000 Euro). Bei 120 000 Euro sind es 10 000 Euro für den ersten Teil plus 25 Prozent von 70 000 Euro, also 17 500 Euro, zusammen 27 500 Euro. Solche gestaffelten Modelle belohnen höhere Umsätze, sollten aber so gebaut sein, dass keine Anreize für unerwünschtes Verhalten entstehen (zum Beispiel Verschieben von Abschlüssen).

**Kontrollfrage zu Aufgabe 1:** Ein Lead ist ein Kontakt mit Interesse. Ein MQL erfüllt Kriterien, nach denen das Marketing ihn als reif für den Vertrieb einstuft (zum Beispiel Zielbranche, Verhalten). Ein SQL hat der Vertrieb geprüft und auf Bedarf, Budget, Entscheider und Zeitplan bestätigt. Ohne schriftliche Kriterien bewerten Marketing und Vertrieb unterschiedlich, Zahlen sind nicht vergleichbar, und es entstehen Streit und Fehlprognosen.

**Kontrollfrage zu Aufgabe 2:** CPL = 6 000 geteilt durch 400 = 15 Euro. CAC = 6 000 geteilt durch 6 = 1 000 Euro. Der Lead kostet wenig, der Kunde dagegen viel, weil nur 1,5 Prozent der Leads zahlen.

**Kontrollfrage zu Aufgabe 3:** Mögliche Signale: Logins pro Monat, Zahl genutzter Module, offene Tickets, NPS, Zahl aktiver Nutzer, Zahlungsverzug. Beispiel Logins: Wer das Produkt nicht nutzt, sieht keinen Wert und kündigt mit hoher Wahrscheinlichkeit bei der nächsten Verlängerung.

**Kontrollfrage zu Aufgabe 4:** 30 mal 0,20 mal 15 000 geteilt durch 60 = 1 500 Euro pro Tag. Hebel: mehr Chancen, höhere Gewinnrate, höherer Auftragswert, kürzerer Zyklus.

**Kontrollfrage zu Aufgabe 5:** Nein. Mit je 300 Besuchern entspricht das 15 gegen 18 Abschlüssen; der Unterschied ist so klein, dass er leicht zufällig sein kann (der z-Test ergibt einen p-Wert deutlich über 0,05). Für eine Aussage braucht man mehr Daten, oder der Effekt müsste größer sein.

</details>

## Erweiterungen

- Ändere die Eingabewerte eines Programms und beschreibe, wie sich das Ergebnis ändert.
- Schreibe zu einem Programm einen kleinen Test, der einen Randfall prüft.

## Quellen

- Skript: [skript.md](skript.md), Kapitel zu Modul 09, Übungsaufgaben und Lösungen.
- Die Programme stammen aus den Lerneinheiten des Skripts.
