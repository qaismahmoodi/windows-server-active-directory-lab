[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory = $true)]
    [string]$SamAccountName
)

Import-Module ActiveDirectory

# Protokoll vorbereiten
$LogOrdner = "C:\Skripte\Logs"
$LogDatei = "$LogOrdner\Austritte.log"

if (-not (Test-Path $LogOrdner)) {
    New-Item -Path $LogOrdner -ItemType Directory -Force | Out-Null
}

try {
    # Benutzer suchen
    $Benutzer = Get-ADUser -Identity $SamAccountName -ErrorAction Stop

    # Gruppenmitgliedschaften abrufen
    $Gruppen = Get-ADPrincipalGroupMembership -Identity $Benutzer

    # Primaere Gruppe (Domänen-Benutzer, RID 513) ausschliessen
    $Gruppen = $Gruppen | Where-Object {
        $_.SID.Value.Split('-')[-1] -ne "513"
    }

    # Austritts- und Loeschdatum berechnen
    $Austritt = Get-Date
    $Loeschdatum = $Austritt.AddDays(30)

    $Beschreibung = "Ausgetreten am $($Austritt.ToString('dd.MM.yyyy')) - loeschen ab $($Loeschdatum.ToString('dd.MM.yyyy'))"

    # Konto deaktivieren
    if ($PSCmdlet.ShouldProcess($SamAccountName, "Konto deaktivieren")) {
        Disable-ADAccount -Identity $Benutzer
        Add-Content -Path $LogDatei -Value "$(Get-Date): Konto $SamAccountName deaktiviert" -WhatIf:$false
    }

    # Gruppen protokollieren und entfernen
    foreach ($Gruppe in $Gruppen) {
        if ($PSCmdlet.ShouldProcess($Gruppe.Name, "Aus Gruppe entfernen")) {
            Add-Content -Path $LogDatei -Value "$(Get-Date): $SamAccountName aus Gruppe $($Gruppe.Name) entfernt" -WhatIf:$false

            Remove-ADGroupMember -Identity $Gruppe -Members $Benutzer -Confirm:$false
        }
    }

    # Beschreibung setzen
    if ($PSCmdlet.ShouldProcess($SamAccountName, "Beschreibung setzen")) {
        Set-ADUser -Identity $Benutzer -Description $Beschreibung
    }

    # Ziel-OU festlegen
    $ZielOU = "OU=Deaktiviert,OU=Klinik,DC=seepark,DC=local"

    # Benutzer verschieben
    if ($PSCmdlet.ShouldProcess($SamAccountName, "In OU Deaktiviert verschieben")) {
        Move-ADObject -Identity $Benutzer.DistinguishedName -TargetPath $ZielOU
    }

    Write-Host "Bearbeitung abgeschlossen: $SamAccountName" -ForegroundColor Green
}
catch {
    Write-Host "Fehler: $($_.Exception.Message)" -ForegroundColor Red
    Add-Content -Path $LogDatei -Value "$(Get-Date): Fehler bei $SamAccountName - $($_.Exception.Message)" -WhatIf:$false
}