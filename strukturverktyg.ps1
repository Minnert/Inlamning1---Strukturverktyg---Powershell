<#
    strukturverktyg.ps1

    Detta script frågar användaren efter ett namn och skapar en huvudmapp
    med undermapparna logs, scripts och temp.

    I logs-mappen skapas även en loggfil med dagens datum.
#>

function Skapa-Struktur {
    param (
        [string]$Namn
    )

    try {
        # Skapar huvudmappen
        New-Item -Path $Namn -ItemType Directory -ErrorAction Stop | Out-Null

        # Skapar undermappar
        New-Item -Path "$Namn\logs" -ItemType Directory -ErrorAction Stop | Out-Null
        New-Item -Path "$Namn\scripts" -ItemType Directory -ErrorAction Stop | Out-Null
        New-Item -Path "$Namn\temp" -ItemType Directory -ErrorAction Stop | Out-Null

        # Skapar loggfil med dagens datum
        $datum = Get-Date -Format "yyyy-MM-dd"
        $tid = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        $loggfil = "$Namn\logs\log-$datum.txt"

        "Struktur skapad: $tid" | Out-File -FilePath $loggfil -Encoding UTF8

        Write-Host "Strukturen har skapats utan fel." -ForegroundColor Green
        Write-Host "Huvudmapp: $Namn"
        Write-Host "Loggfil: $loggfil"
    }
    catch {
        # Felhantering om något går fel, exempelvis om mappen redan finns
        Write-Host "Ett fel uppstod när strukturen skulle skapas." -ForegroundColor Red
        Write-Host "Felmeddelande: $($_.Exception.Message)"
    }
}

# Frågar användaren efter namn på strukturen
$namn = Read-Host "Ange namn på kundsystem eller miljö"

# Kontrollerar att användaren inte lämnat fältet tomt
if ([string]::IsNullOrWhiteSpace($namn)) {
    Write-Host "Du måste ange ett namn." -ForegroundColor Yellow
}
else {
    Skapa-Struktur -Namn $namn
}