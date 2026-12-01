# Apunts 1

## Fase 1

1. **Buscar la comanda principal** *(primera paraula poc llegible)*

   ```powershell
   New-ADOrgazitationalUnit -Name usuaris -Path OU=musiccloud ...
   ```

2. **Identificar parts variables i parts fixes.**
   - Variables: `-Name`, `-Path`
   - Fixes: no n'hi ha

3. **Crear el fitxer de dades d'entrada.** Agafem les variables del punt 2 i les separem per un identificador (`;`).

   ```
   name;path        ← capçalera del fitxer
   ```

4. **Posar dades correctes en el fitxer del punt 3, després de la capçalera.**

   ```
   name;path
   musiccloud;dc=musiccloud,dc=local
   usuaris;ou=musiccloud,dc=m…,dc=local
   ```
   *(la segona línia té una part tatxada i la ruta del tros "dc=m…" és poc llegible)*

5. **Pensar en situacions no normals (errors).**
   - La ruta del `path` no és vàlida.
   - La unitat (OU) ja existeix.
   - La ruta del fitxer no és vàlida.

6. **Pensar què farà el programa per cada situació d'error.**
   - Si no puc llegir les dades del fitxer ⇒ cancel·lar.

---

## Fase 2

### Codi principal

- Llegir el fitxer
- Per cada fila del fitxer:
  - **fer →** processar la fila llegida del fitxer

### Versions

- **Versió 1** → sense errors!! Dades correctes.
- Fer una versió nova per cada error (punt 5 de la fase 1).

### Proves

- **Fer proves!!** (per cada versió)
  - Ha de funcionar amb les dades de les versions anteriors.

| Camí feliç | Camí infeliç |
|---|---|
| Fitxer `.csv` amb tot **OK** | Fitxer `.csv` amb dades no correctes: |
| | → rutes incorrectes |
| | → OUs duplicades |
