# 7.4. Crea un script que creï l'OU principal si no existeix i que creï únicament les UO descendents 
# que encara no existeixin. El script s'ha de poder executar més d'una vegada sense generar 
# errors ni duplicar objectes.

$ou_principal = Get-ADOrganizationalUnit -Filter 'Name -eq "MusicCloud"'
# Si la OU no existeix es crea una
if (-not $ou_principal){
    New-ADOrganizationalUnit -Name "MusicCloud" -Path "DC=musiccloud,DC=local"    
}
foreach ($nom in "Usuaris","Equips","Grups"){
    $ou_descendents = Get-ADOrganizationalUnit -Filter "Name -eq '$nom'" -SearchBase "OU=MusicCloud,DC=musiccloud,DC=local" -SearchScope OneLevel
    if (-not $ou_descendents){
        New-ADOrganizationalUnit -Name $nom -Path "OU=MusicCloud,DC=musiccloud,DC=local"
    }
}