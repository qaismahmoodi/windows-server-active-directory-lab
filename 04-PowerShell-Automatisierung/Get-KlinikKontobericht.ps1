
<#
.SYNOPSIS
Erstellt einen Kontobericht der Klinik als CSV-Datei.

.EXAMPLE
.\Get-KlinikKontobericht.ps1

.EXAMPLE
.\Get-KlinikKontobericht.ps1 -Pfad C:\Skripte\Berichte\Konten.csv

.EXAMPLE
.\Get-KlinikKontobericht.ps1 -OU "OU=Klinik,DC=seepark,DC=local"
#>

param(
    [string]$OU = 'OU=Klinik,DC=seepark,DC=local',

    [string]$Pfad = 'C:\Skripte\Berichte\Kontobericht.csv'
)

try {

    # Prüfen, ob die angegebene OU existiert
    Get-ADOrganizationalUnit -Identity $OU -ErrorAction Stop | Out-Null

    # Benutzer aus Active Directory auslesen
    $Benutzer = Get-ADUser -Filter * `
        -SearchBase $OU `
        -SearchScope Subtree `
        -Properties Department, LastLogonDate, PasswordLastSet `
        -ErrorAction Stop

    # Gewünschte Spalten auswählen und sortieren
    $Bericht = $Benutzer |
        Select-Object Name, SamAccountName, Department, Enabled, LastLogonDate, PasswordLastSet |
        Sort-Object Department, Name

    # Zielordner erstellen, falls er nicht existiert
    $Ordner = Split-Path -Path $Pfad -Parent

    if (!(Test-Path $Ordner)) {
        New-Item -Path $Ordner -ItemType Directory -Force -ErrorAction Stop | Out-Null
    }

    # CSV-Datei erstellen
    $Bericht | Export-Csv -Path $Pfad `
        -Delimiter ';' `
        -Encoding UTF8 `
        -NoTypeInformation `
        -ErrorAction Stop

    Write-Host "Bericht erfolgreich gespeichert: $Pfad" -ForegroundColor Green

    Write-Host "Anzahl der Benutzer: $($Bericht.Count)"

}

catch {

    Write-Warning "Bericht fehlgeschlagen: $($_.Exception.Message)"

}