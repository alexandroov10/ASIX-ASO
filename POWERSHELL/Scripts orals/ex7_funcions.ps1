param(
    [Parameter(Mandatory=$true)]
    [string[]]$nomOU,
    [Parameter(Mandatory=$false)]
    [string]$ruta = "DC=musiccloud,DC=local"
)

function comprovacio_ruta {
    try {
        Get-ADObject -Identity $ruta -ErrorAction Stop
    }
    catch {
        exit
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

comprovacio_ruta

foreach ($unitat in $nomOU) {
    $existeix = comprovacio_ou

    if ($existeix -eq $false) {
        crear_ou
    }
}