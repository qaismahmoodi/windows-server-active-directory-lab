# Windows Server 2025 & Active Directory – Praktisches Administrationsprojekt

## Projektinformationen

- **Projekttyp:** Praktisches IT-Administrationsprojekt im Rahmen einer Weiterbildung
- **Bildungsträger:** Syntax Institut
- **Zeitraum:** 2026
- **Umgebung:** Virtuelle Laborumgebung

## Projektübersicht

Dieses Projekt wurde im Rahmen meiner Weiterbildung im Bereich IT-Administration am Syntax Institut durchgeführt.

Ziel des Projekts war der Aufbau und die Verwaltung einer Windows-Server-2025-Umgebung. Dabei wurden eine Active-Directory-Domäne eingerichtet, Benutzer und Gruppen verwaltet, Gruppenrichtlinien konfiguriert, Dateifreigaben und Zugriffsberechtigungen eingerichtet sowie administrative Aufgaben mit PowerShell automatisiert.

Zusätzlich wurde ein Windows-11-Client in die Domäne aufgenommen und die angewendeten Konfigurationen überprüft.

## Verwendete Technologien

- Windows Server 2025
- Windows 11
- Hyper-V
- Active Directory Domain Services (AD DS)
- DNS
- DHCP
- Gruppenrichtlinien (GPO)
- Windows File Server
- NTFS- und Freigabeberechtigungen
- PowerShell
- Windows-Aufgabenplanung (Task Scheduler)

## Durchgeführte praktische Aufgaben

### 1. Active Directory, DNS und DHCP

- Installation und Konfiguration von Active Directory Domain Services.
- Einrichtung einer Active-Directory-Domäne.
- Erstellung und Verwaltung von Organisationseinheiten (OUs).
- Erstellung und Verwaltung von Benutzerkonten und Sicherheitsgruppen.
- Konfiguration und Überprüfung des DNS-Dienstes.
- Einrichtung von DHCP-Bereichen und Adresspools.

### 2. Gruppenrichtlinienverwaltung (GPO)

- Erstellung und Konfiguration von Gruppenrichtlinienobjekten.
- Konfiguration der automatischen Netzlaufwerkzuordnung.
- Konfiguration der Druckerbereitstellung über Gruppenrichtlinien.
- Überprüfung der angewendeten Gruppenrichtlinien auf einem Windows-11-Client.
- Auswertung von Gruppenrichtlinienergebnissen und Berichten.

### 3. File Server und Berechtigungsverwaltung

- Einrichtung von Netzwerkfreigaben.
- Strukturierung von Abteilungs- und Arbeitsplatzordnern.
- Konfiguration von Freigabeberechtigungen.
- Konfiguration und Überprüfung von NTFS-Berechtigungen.
- Verwaltung von Zugriffsrechten für Benutzer und Gruppen.

### 4. PowerShell-Automatisierung

Erstellung und Ausführung von PowerShell-Skripten zur Automatisierung administrativer Aufgaben:

- `New-KlinikBenutzer.ps1` – Erstellung von Benutzerkonten.
- `Disable-KlinikBenutzer.ps1` – Deaktivierung von Benutzerkonten.
- `Get-KlinikKontobericht.ps1` – Erstellung von Benutzerkonto-Berichten.

Weitere praktische Aufgaben:

- Erstellung einer geplanten Aufgabe zur regelmäßigen Erstellung eines Benutzerkonto-Berichts.
- Konfiguration der automatischen Ausführung jeden Montag um 06:00 Uhr.
- Überprüfung der PowerShell-Befehle und administrativen Abläufe.

### 5. Integration eines Windows-11-Clients

- Aufnahme eines Windows-11-Clients in die Active-Directory-Domäne.
- Überprüfung der Domänenmitgliedschaft.
- Kontrolle der angewendeten Gruppenrichtlinien.
- Überprüfung der Netzlaufwerk- und Druckerkonfiguration.

## Repository-Struktur

```text
windows-server-active-directory-lab/
│
├── 01-Active-Directory-DNS-DHCP/
│
├── 02-Group-Policy-GPO/
│
├── 03-File-Server-Berechtigungen/
│
├── 04-PowerShell-Automatisierung/
│
├── 05-Windows-11-Client-Domain-Integration/
│
└── README.md
```

## Projektdokumentation und Nachweise

Dieses Repository enthält Screenshots, Konfigurationsnachweise und PowerShell-Skripte, die die durchgeführten praktischen Übungen und deren Ergebnisse dokumentieren.

Die Dateien sind thematisch in separaten Ordnern organisiert, um eine übersichtliche und nachvollziehbare Dokumentation der einzelnen Administrationsbereiche zu ermöglichen.

## Hinweis

Dieses Projekt wurde im Rahmen meiner beruflichen Weiterbildung am Syntax Institut in einer virtuellen Laborumgebung durchgeführt.

Es handelt sich um ein praktisches Schulungsprojekt und nicht um eine produktive Unternehmensumgebung oder berufliche Projekterfahrung.
