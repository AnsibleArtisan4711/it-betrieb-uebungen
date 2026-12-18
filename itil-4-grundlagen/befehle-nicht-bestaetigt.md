# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle geprüft, nicht ausgeführt; **L** = real in der Testumgebung ausgeführt (Python 3); **–** = weder noch.

| Modul | Aussage oder Befehl | Status | Was zu prüfen ist |
|---|---|---|---|
| Alle | ITIL-4-Begriffe (sieben Leitprinzipien, fünf SVS-Komponenten, sechs Aktivitäten der Wertschöpfungskette, sieben Schritte des Continual Improvement Model, Change-Typen) | – | Gegen das ITIL-4-Foundation-Buch abgleichen |
| 08 | Begriff „Continual Improvement Register“ (in ITIL v3 „CSI Register“) | – | Im Buch nachsehen |
| 07 | Rollen im Servicebetrieb: ob ITIL 4 feste Rollen vorgibt | – | Im Buch nachsehen |
| alle | Namen der Practice Guides, Stand der Quellen | – | Quellen prüfen |
| 07 | MTTR/MTBF-Rechnung | L (Python) | – |

Die Liste ist aus den Warnhinweisen der Module zusammengestellt und **nicht vollständig**; maßgeblich ist der Text der jeweiligen Übung („nicht bestätigt“).

**Nachtrag 18.12.2026:** `rechner.py` (Modul 07) wurde im Cloud-Container erneut ausgeführt; die Ausgabe ist mit `beispiele/rechner.ausgabe.txt` identisch, eine Variante mit drei Ausfällen von je 1 h ergab MTTR 1,00 h und 98,21 %. Alle anderen Schritte sind Vorgehensschritte ohne Ausführung. Die ITIL-4-Begriffe (Leitprinzipien, SVS, Change-Typen, Continual Improvement Model, RACI) sind weiter nicht gegen das Buch geprüft.
