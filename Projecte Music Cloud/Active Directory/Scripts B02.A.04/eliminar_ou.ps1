# 7.1. Crea un script per eliminar totes les OUs creades en la pràctica
Get-ADOrganizationalUnit -Filter * | Where-Object { $_.DistinguishedName -like "*OU=MusicCloud,DC=musiccloud,DC=local" } |
    Set-ADOrganizationalUnit -ProtectedFromAccidentalDeletion $false
Remove-ADOrganizationalUnit -Identity "OU=MusicCloud,DC=musiccloud,DC=local" -Recursive