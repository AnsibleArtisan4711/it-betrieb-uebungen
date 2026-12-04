# Werkzeuge einrichten (P42)

*Erstellt am 04.12.2026. Nicht ausgeführt.*

## Was du brauchst

| Werkzeug | Wofür | Wann |
|---|---|---|
| Windows mit Hyper-V (Pro oder höher), laut Lehrplan mindestens 16 GB RAM | beide VMs | alle Module |
| VM `zammad-srv` mit Ubuntu Server 24.04 | Zammad, Elasticsearch, Mailpit | alle Module |
| VM `client-pc` mit Windows 11 und Browser | Bedienung und Tests | alle Module |
| Zammad, Elasticsearch, Mailpit | Anwendung, Suche, Testpostfach | ab Modul 02 |
| Python 3 | Fristrechnung `sla_frist.py` | Modul 04 |

Den Ressourcenbedarf von Zammad und Elasticsearch vor dem Anlegen der VM in der [Zammad-Dokumentation](https://docs.zammad.org) nachlesen.

## Hyper-V vorbereiten

PowerShell **als Administrator** auf dem Host; danach ist ein Neustart nötig:

```powershell
Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V -All
```

Nach dem Neustart:

```powershell
Get-VMSwitch
New-VMSwitch -Name "Private-Switch" -SwitchType Private
```

Den zweiten Befehl nur ausführen, wenn der Switch noch fehlt.

## VMs anlegen

1. ISO-Dateien von Ubuntu Server 24.04 und Windows 11 (Testversion oder eigene Lizenz) nur von den Herstellerseiten laden.
2. Hyper-V-Manager → Neu → Virtueller Computer; Namen `zammad-srv` und `client-pc`.
3. Beide installieren, Laborkennwörter wählen und außerhalb des Repositories notieren.
4. Vor Modul 02 einen Prüfpunkt je VM anlegen.

## Alles Weitere

Installation von Zammad, Elasticsearch und Mailpit: Modul 02. Netzwerk: Modul 01.

## Aufräumen

VMs im Hyper-V-Manager löschen, die zugehörigen Datenträgerdateien entfernen und `Private-Switch` nur löschen, wenn ihn keine andere VM nutzt.
