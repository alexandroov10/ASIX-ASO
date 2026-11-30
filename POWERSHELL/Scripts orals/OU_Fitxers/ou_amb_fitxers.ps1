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
    param(
        [Parameter(Mandatory=$true)]
        [string]$nom_ou,
        [Parameter(Mandatory=$true)]
        [string]$ruta_ou
    )
    try {
        $null = Get-ADOrganizationalUnit -Identity "OU=$nom_ou,$ruta_ou" -ErrorAction Stop
        return $true
    }
    catch {
        return $false
    }
}

function crear_ou {
    param(
        [Parameter(Mandatory=$true)]
        [string]$ou_crear,
        [Parameter(Mandatory=$true)]
        [string]$ruta_crear
    )
    try {
        New-ADOrganizationalUnit -Name $ou_crear -Path $ruta_crear -ErrorAction Stop
    }
    catch {
    }
}


######## MAIN ############

comprovar_csv
$dades = Import-Csv -Path $fitxer -Delimiter ";"

foreach ($dada in $dades) {
    if ((comprovacio_ruta $dada.ruta) -eq $true) {
        if (-not (comprovacio_ou $dada.nomOU $dada.ruta)){
            crear_ou $dada.nomOU $dada.ruta

        }
    }
}