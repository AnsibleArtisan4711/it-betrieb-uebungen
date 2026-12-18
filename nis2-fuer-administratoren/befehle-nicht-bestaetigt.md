# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle gelesen; **L** = real in der Testumgebung ausgeführt (Python 3); **–** = weder noch.

| Modul | Aussage oder Befehl | Status | Was zu prüfen ist |
|---|---|---|---|
| 01, 08 | Umsetzungsstand NISG 2026 (Inkrafttreten 01.10.2026 laut Sekundärquelle, Seite ohne Datum) | – | Gesetzestext im RIS und Stand bei der zuständigen Behörde prüfen |
| 01, 02, 08 | Fristen für Registrierung (31.12.2026 oder 01.01.2027) und Selbstdeklaration (30.09.2027 oder 01.10.2027): Widerspruch in der Quelle | – | Im Gesetz klären |
| 02 | Schwellen, Sektorlisten (Anlagen 1 und 2), Größe für „wesentlich“ und „wichtig“, Zählweise | L (Python, Kursregel), Regel – | Im Gesetz prüfen |
| 04 | Maßnahmenliste Art. 21 Abs. 2 (nach Wiedergabe auf gesetze.legal) | Q (Wiedergabe gelesen) | Wortlaut auf EUR-Lex vergleichen |
| 04 | Skalen und Klassengrenzen der Risikomatrix | L (Python, Annahme) | – |
| 06 | Kriterien des erheblichen Vorfalls; Fristen 24 h, 72 h, ein Monat (Wiedergabe Art. 23) | Q, L (Python) | Wortlaut und österreichisches Gesetz prüfen |
| 06 | Frist des Abschlussberichts: Richtlinie („nach der Meldung“) gegen Austrian Standards („nach der Frühwarnung“) | L (beide Werte gerechnet) | Im Gesetz klären |
| 08 | Sanktionsrahmen und Nachweise ab 01.10.2028 (Austrian Standards) | Q (Sekundärquelle) | Im Gesetz prüfen |
| alle | Durchführungsverordnung (EU) 2024/2690, Leitfäden von Behörden und CERT.at | – | nicht geprüft |

Die Liste ist aus den Warnhinweisen der Module zusammengestellt und **nicht vollständig**; maßgeblich ist der Text der jeweiligen Übung.

**Nachtrag 18.12.2026:** die Ausgabe entsprach `beispiele/` ohne Abweichung Nicht ausgeführt: Gesetzestexte und Fristen (nicht an der Quelle geprüft, keine Rechtsberatung), Schreib- und Planungsaufgaben.  Es wurde keine externe Quelle gelesen.
