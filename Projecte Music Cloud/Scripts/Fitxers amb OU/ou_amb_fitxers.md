1. Funcio principal del scripts:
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

5. 