param(
    [Parameter(Mandatory=$false)]
    [string]$fitxer = ".\OU_Fitxers\ou.csv"
)

function comprovar_csv{
    if (-not (Test-Path $fitxer)) {
        Exit
    }
}
function comprovacio_ruta {
    param(
        [Parameter(Mandatory=$true)]
        [string]$ruta
    )
    try {
        $null = Get-ADObject -Identity $ruta -ErrorAction Stop
        return $true
    }
    catch {
        return $false
    }
}

function comprovacio_ou {
    $existeix = $true
    try {
        Get-ADOrganizationalUnit -Identity "OU=$unitat,$ruta" -ErrorAction Stop
    }
    catch {
        $existeix = $false
    }
    return $existeix
}

function crear_ou {
    try {
        New-ADOrganizationalUnit -Name $unitat -Path $ruta -ErrorAction Stop
    }
    catch {
    }
}

comprovar_csv
comprovacio_ruta
$dades = Import-Csv -Path $fitxer -Delimiter ";"
foreach ($unitat in $nomOU) {
    $existeix = comprovacio_ou

    if ($existeix -eq $false) {
        crear_ou
    }
}