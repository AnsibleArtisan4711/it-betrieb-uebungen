# Anmerkungen zum Lehrplan P42

Beim Ausarbeiten aufgefallene Punkte. Der Lehrplan selbst wurde **nicht** verändert.

| Nr. | Modul | Befund | Vorschlag |
|---|---|---|---|
| 1 | Kopf | **Zammad-Version:** Laut Dokumentation 7.x, genaue Version nicht geprüft. | Beim Aufbau Version notieren. |
| 2 | 06 | **Mailpit-Passwort `Lab-Passwort-1`:** Laborwert, in keiner realen Umgebung verwenden. | – |
| 3 | alle | **Zeitaufwand:** Besonders Modul 2 und 6 sind unerprobt; ob 6 bzw. 7 UE reichen, ist offen. | Nach erstem Durchlauf anpassen. |
| 4 | 02 | **Verbindung zu Elasticsearch fehlte** in der Aufgabenstellung (URL, Benutzer, Passwort, Zertifikat, Suchindex). | In „Schritt für Schritt“ ergänzt (04.12.2026); Aufgabentext unverändert. |
| 5 | 01, 06, 08 | Die Aufgaben nennen Dateien unter `dateien/`; sie liegen direkt im Modulordner. | Pfade in den Aufgaben anpassen. |
| 6 | 08 | `api-ticket.ps1` setzt im Artikel keinen `sender`; laut API-Dokumentation gilt dann „Agent“. | `sender = "Customer"` ergänzen. |
