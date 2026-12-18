# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle gelesen; **L** = real in der Testumgebung ausgeführt (Python 3); **–** = weder noch.

| Modul | Aussage oder Befehl | Status | Was zu prüfen ist |
|---|---|---|---|
| alle | Methodenaussagen (Bestandsaufnahme, STAR, Drei-Farben-Verfahren, Anerkennen–Erklären–Wenden, Feedbackraster) | – | Mit dem Material des Dozenten abgleichen |
| 01 | `entscheidung.py`: Rechenweg (Gewicht mal Punkte) | L (Python) | Annahmen im Kopf des Skripts lesen |
| 02 | `tracker_auswerten.py`: Definition der Rücklaufquote | L (Python) | Definition ist eine Kursannahme |
| 02 | Angaben zu Portalen und zum AMS eJob-Room | – | Aktuelle Funktionen prüfen |
| 03 | Pflichtbestandteile, Foto, persönliche Angaben; Wirkungsweise von Bewerbermanagementsystemen | – | Quellen prüfen; Kopiertest mit `pdftotext` nicht getestet |
| 06 | Unzulässige Fragen und Gleichbehandlungsrecht | – | Rechtslage prüfen |
| 07 | Kollektivvertrag für IT-Stellen, Entgelttransparenz, All-in-Klausel, Konkurrenzklausel, Probezeit | – | Rechtslage und Kollektivvertrag prüfen (zeitkritisch) |
| alle | Zahlen, Termine, Gehälter, Unternehmen, Personen | – | sind erfunden |

Die Liste ist aus den Warnhinweisen der Module zusammengestellt und **nicht vollständig**; maßgeblich ist der Text der jeweiligen Übung.

**Nachtrag 18.12.2026:** die Ausgabe entsprach `beispiele/` ohne Abweichung Nicht ausgeführt: Schreib- und Übungsaufgaben (Lebenslauf, Anschreiben, Mock-Interview, Gehaltsverhandlung); es gibt keine Befehle in einer fremden Umgebung. Die Rechenhilfen werden mit Dateiargument aufgerufen, zum Beispiel `python3 entscheidung.py kriterien_beispiel.csv`; ohne Argument erscheint nur der Aufrufhinweis. Es wurde keine externe Quelle gelesen.
