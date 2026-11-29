# - 7.3. Crea un script que crei l'OU principal i les OUs descendents: Usuaris, Equips i Grups

New-ADOrganizationalUnit -Name "MusicCloud" -Path "DC=musiccloud,DC=local"
New-ADOrganizationalUnit -Name "Usuaris" -Path "OU=MusicCloud,DC=musiccloud,DC=local" 
New-ADOrganizationalUnit -Name "Equips" -Path "OU=MusicCloud,DC=musiccloud,DC=local"
New-ADOrganizationalUnit -Name "Grups" -Path "OU=MusicCloud,DC=musiccloud,DC=local"