[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$Datei = "C:\Skripte\Daten\Eintritte.csv",
    [string]$ZielOU = "OU=Benutzer,OU=Klinik,DC=seepark,DC=local",
    [string]$LogPfad = "C:\Skripte\Logs\Onboarding.log"
)

# Protokollierungsfunktion
function Write-Log {
    param([string]$Text)

    $Zeit = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $Eintrag = "$Zeit - $Text"

    Add-Content -Path $LogPfad -Value $Eintrag -Encoding UTF8 -WhatIf:$false
    Write-Host $Eintrag
}

# Funktion zur Erstellung des Anmeldenamens
function ConvertTo-KlinikName {
    param(
        [string]$Vorname,
        [string]$Nachname
    )

    $Name = ($Vorname.Substring(0,1) + "." + $Nachname).ToLowerInvariant()

    $Name = $Name.Replace("ä","ae")
    $Name = $Name.Replace("ö","oe")
    $Name = $Name.Replace("ü","ue")
    $Name = $Name.Replace("ß","ss")

    $Name = $Name.Normalize([Text.NormalizationForm]::FormD)
    $Name = $Name -replace '\p{Mn}', ''
    $Name = $Name -replace '[^a-z0-9.-]', ''

    return $Name
}

# CSV-Datei einlesen
$Eintritte = Import-Csv -Path $Datei -Delimiter ";" -Encoding UTF8 -ErrorAction Stop

# Startpasswort einmalig abfragen
$Kennwort = Read-Host "Startpasswort eingeben" -AsSecureString

foreach ($zeile in $Eintritte) {

    try {

        # Prüfen, ob Personalnummer bereits existiert
        $Vorhanden = Get-ADUser -Filter "EmployeeID -eq '$($zeile.Personalnummer)'"

        if ($Vorhanden) {
            Write-Log "Übersprungen: Personalnummer $($zeile.Personalnummer) existiert bereits."
            continue
        }

        # Gruppe überprüfen
        $Gruppe = Get-ADGroup -Identity $zeile.Abteilung -ErrorAction Stop

        # Anmeldenamen erstellen
        $BasisName = ConvertTo-KlinikName -Vorname $zeile.Vorname -Nachname $zeile.Nachname

        $BenutzerName = $BasisName
        $Nummer = 2

        # Doppelte Anmeldenamen vermeiden
        while (Get-ADUser -Filter "SamAccountName -eq '$BenutzerName'") {
            $Suffix = $Nummer.ToString()
            $MaxLaenge = 20 - $Suffix.Length
            $BenutzerName = $BasisName.Substring(0, [Math]::Min($BasisName.Length, $MaxLaenge)) + $Suffix
            $Nummer++
        }

        # Benutzerdaten vorbereiten
        $BenutzerDaten = @{
            Name                  = "$($zeile.Vorname) $($zeile.Nachname)"
            GivenName             = $zeile.Vorname
            Surname               = $zeile.Nachname
            SamAccountName        = $BenutzerName
            UserPrincipalName     = "$BenutzerName@seepark.local"
            Department            = $zeile.Abteilung
            EmployeeID            = $zeile.Personalnummer
            Path                  = $ZielOU
            AccountPassword       = $Kennwort
            ChangePasswordAtLogon = $true
            Enabled               = $true
            ErrorAction           = "Stop"
        }

        # Befristung berücksichtigen
        if ($zeile.Befristet_bis) {

            $Ablaufdatum = [datetime]::ParseExact(
                $zeile.Befristet_bis,
                "dd.MM.yyyy",
                [Globalization.CultureInfo]::InvariantCulture
            ).AddDays(1)

            $BenutzerDaten.AccountExpirationDate = $Ablaufdatum
        }

        # Benutzer erstellen und Gruppe zuweisen
        if ($PSCmdlet.ShouldProcess($BenutzerName, "Benutzer anlegen")) {

            New-ADUser @BenutzerDaten

            Add-ADGroupMember -Identity $Gruppe -Members $BenutzerName -ErrorAction Stop

            Write-Log "Erfolg: $BenutzerName wurde angelegt und der Gruppe $($zeile.Abteilung) hinzugefügt."
        }
        else {
            Write-Log "WhatIf: $BenutzerName würde angelegt und der Gruppe $($zeile.Abteilung) hinzugefügt."
        }

    }
    catch {
        Write-Log "Fehler bei Personalnummer $($zeile.Personalnummer): $($_.Exception.Message)"
    }
}