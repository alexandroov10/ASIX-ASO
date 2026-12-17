<# 1. Funcio principal del scripts:
> Crear las unitas organitzatives amb un fitxers csv amb la informacio
```powershell
New-ADOrganizationalUnit -Name $nomOU -Path $rutaOU
```

2. Variables i parts fixes:
>  $nomOU, $rutaOU

3. Fitxer de dades:
> El fitxer es separara per "," nomOU,rutaOU

4. Situacions no normals (errors)
> 1. El fitxer no existeix o ruta incorrecte del fitxer
> 2. OU ja existeix
> 3. Ruta no valida per crear

5. Que pasaria en cada cas
> 1. El script sortiria del programa per no trobar el fitxer i es registra amb un error
> 2. Donaria un error de on la OU existeix i no crearia un duplicat, es registra amb un warning
> 3. Torna un error i no crear la OU i es registra amb un warning 

6. Estructura del scripts
    1.Importa el fitxer
    2.Comprovar la ruta si existeix
    3.Comprova si la OU ja existeix
    4.Sino existeix llegeix el fitxer i crear fila per fila
#>

function comprovar_ruta{
    param(
        [Parameter(Mandatory=$true)]
        [string]$ruta
    )
    try{
        Get-ADObject -Identity $ruta -ErrorAction Stop
        return $true
    }
    catch{
        return $false
    }
}

function comprovar_ou {
    param (
        [Parameter(Mandatory=$true)]
        [string]$nomOU,
        [Parameter(Mandatory=$true)]
        [string]$rutaOU
    )
    try{
        Get-ADOrganizationalUnit -Filter 'Name -like $nomOU' -ErrorAction Stop
        return $true
    }
    catch{
        return $false
    } 
}

function crear_ou{
    param(
        [Parameter(Mandatory=$true)]
        [string]$crear_ou,
        [Parameter(Mandatory=$true)]
        [string]$crear_ruta
    )
    try {
        New-ADOrganizationalUnit -Name $crear_ou -Path $crear_ruta -ErrorAction Stop
    }
    catch {
    }
}

function escriure_log{
    param(
        [Parameter(Mandatory=$true)]
        [string]$missatge,
        [string]$nivell
    )
    $linea = "{0:yyyy-MM-dd HH:mm:ss} [{1}] {2}" -f (Get-Date), $nivell, $missatge
    Add-Content -Path $fitxer_log -Value $linea
}

########## EXECUCIO #########
$fitxer_log = Join-Path -Path $PSScriptRoot ".\logs\registre.log" ("log_{0:yyyyMMdd_HHmms}.log") -f (Get-Date)

$fitxer_csv = Join-Path -Path $PSScriptRoot ".\dades\dades.csv"
if ((Test-Path $fitxer_csv) -eq $true){
    $dades = Import-Csv -Path $fitxer_csv
}
else {
    Write-Host "Fitxer no trobat"
    Exit
}


foreach ($dada in $dades){
    if((comprovar_ruta $dada.rutaOU) -eq $true){
        if(-not (comprovar_ou $dada.nomOU $dada.rutaOU)){
            try{
                crear_ou $dada.nomOU $dada.rutaOU
            }
            catch{
                Write-Warning "Error creant les OU"
            }
        }
    }
}

