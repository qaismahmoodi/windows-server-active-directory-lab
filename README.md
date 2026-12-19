# Windows Server 2025 & Active Directory Infrastructure

## Project Information

- **Project Type:** Practical IT Administration Training Project
- **Training Provider:** Syntax Institut
- **Year:** 2026
- **Environment:** Virtual Lab Environment

## Project Overview

This project was completed as part of my practical IT administration training at Syntax Institut.

The objective was to build and manage a Windows Server 2025 environment, configure an Active Directory domain, manage users and groups, implement Group Policy settings, configure file sharing and permissions, and automate administrative tasks using PowerShell.

The project also included integrating a Windows 11 client into the domain and verifying the applied configurations.

## Technologies Used

- Windows Server 2025
- Windows 11
- Hyper-V
- Active Directory Domain Services (AD DS)
- DNS
- DHCP
- Group Policy (GPO)
- File Server
- NTFS and Share Permissions
- PowerShell
- Windows Task Scheduler

## Practical Tasks

### 1. Active Directory, DNS and DHCP

- Installation and configuration of Active Directory Domain Services.
- Creation and configuration of an Active Directory domain.
- Creation of Organizational Units (OUs).
- Management of user accounts and security groups.
- Configuration and verification of DNS.
- Configuration of DHCP scopes and address pools.

### 2. Group Policy Management (GPO)

- Creation and configuration of Group Policy Objects.
- Configuration of network drive mapping.
- Configuration of printer deployment through Group Policy.
- Verification of applied policies on a Windows 11 client.
- Review of Group Policy results and reports.

### 3. File Server and Permissions

- Configuration of shared folders.
- Organization of departmental and workstation folders.
- Configuration of share permissions.
- Configuration and verification of NTFS permissions.
- Management of access rights for users and groups.

### 4. PowerShell Automation

Development and execution of PowerShell scripts for administrative tasks:

- `New-KlinikBenutzer.ps1` – Creating user accounts.
- `Disable-KlinikBenutzer.ps1` – Disabling user accounts.
- `Get-KlinikKontobericht.ps1` – Generating account reports.

Additional practical tasks:

- Creating a scheduled task for a weekly account report.
- Configuring the task to run every Monday at 06:00.
- Reviewing PowerShell command history and administrative operations.

### 5. Windows 11 Client Integration

- Joining a Windows 11 client to the Active Directory domain.
- Verifying domain membership.
- Checking Group Policy application.
- Verifying network drive and printer configurations.

## Repository Structure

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

## Documentation and Evidence

This repository contains screenshots, configuration examples and PowerShell scripts documenting the practical exercises and results of the project.

The documentation is organized into separate folders to make the individual administration topics easier to review.

## Disclaimer

This project was completed in a virtual training lab as part of my professional IT training at Syntax Institut.

It is a practical learning project and does not represent a production environment or professional work experience.
