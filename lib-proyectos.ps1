# lib-proyectos.ps1 - funciones compartidas para registrar proyectos en el segundo cerebro.
# Se carga con:  . "$PSScriptRoot\lib-proyectos.ps1"
# Nota: este archivo es solo ASCII a proposito (PowerShell 5.1 lee mal los acentos
# en scripts UTF-8 sin BOM). Las rutas con tilde se calculan, no se escriben.

$RaizProyectos = Split-Path $PSScriptRoot -Parent          # ...\Documents\Proyectos C?sar
$Boveda        = Join-Path $RaizProyectos 'segundo-cerebro'
$Utf8          = New-Object System.Text.UTF8Encoding($false)

function Read-Texto([string]$Ruta)  { [IO.File]::ReadAllText($Ruta, $Utf8) }
function Write-Texto([string]$Ruta, [string]$Texto) {
    $dir = Split-Path $Ruta -Parent
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force $dir | Out-Null }
    [IO.File]::WriteAllText($Ruta, $Texto, $Utf8)
}

# Lee las propiedades (frontmatter) "clave: valor" de una nota.
function Get-Propiedades([string]$Texto) {
    $props = @{}
    if ($Texto -match '(?s)^---\r?\n(.*?)\r?\n---') {
        foreach ($linea in ($Matches[1] -split '\r?\n')) {
            if ($linea -match '^([A-Za-z_]+):\s*(.*)$') { $props[$Matches[1]] = $Matches[2].Trim().Trim('"') }
        }
    }
    return $props
}

# Cambia (o agrega) una propiedad del frontmatter.
function Set-Propiedad([string]$Texto, [string]$Clave, [string]$Valor) {
    if ($Texto -match "(?m)^$Clave\s*:") {
        return [regex]::Replace($Texto, "(?m)^$Clave\s*:.*$", "${Clave}: $Valor")
    }
    return [regex]::Replace($Texto, '(?m)\A---\r?\n', "---`n${Clave}: $Valor`n")
}

function Get-UriArchivo([string]$Ruta) { ([Uri]$Ruta).AbsoluteUri }

# Crea o actualiza la ficha del proyecto en el segundo cerebro.
# Devuelve 'creada', 'actualizada' o 'sin cambios'.
function Register-Proyecto {
    param([Parameter(Mandatory = $true)][string]$Nombre, [string]$Area = 'desarrollo')

    if (-not (Test-Path $Boveda)) { throw "No encuentro el segundo cerebro en $Boveda" }

    $carpeta = Join-Path $RaizProyectos $Nombre
    $inicio  = Join-Path $carpeta 'docs\00-Inicio.md'
    $ficha   = Join-Path $Boveda "01-Proyectos\$Nombre\$Nombre.md"
    $hoy     = Get-Date -Format 'yyyy-MM-dd'

    # Datos que vienen del cerebro del propio proyecto (docs/00-Inicio.md), si existe
    $datos = @{}
    if (Test-Path $inicio) { $datos = Get-Propiedades (Read-Texto $inicio) }

    if (Test-Path $ficha) {
        $texto = Read-Texto $ficha
        $antes = $texto
        foreach ($k in 'estado', 'prioridad', 'area', 'descripcion', 'actualizado', 'repositorio', 'completado') {
            if ($datos.ContainsKey($k) -and $datos[$k]) { $texto = Set-Propiedad $texto $k $datos[$k] }
        }
        if ($texto -ne $antes) { Write-Texto $ficha $texto; return 'actualizada' }
        return 'sin cambios'
    }

    $estado      = if ($datos.estado)      { $datos.estado }      else { 'activo' }
    $prioridad   = if ($datos.prioridad)   { $datos.prioridad }   else { 'media' }
    $area        = if ($datos.area)        { $datos.area }        else { $Area }
    $descripcion = if ($datos.descripcion) { $datos.descripcion } else { 'Proyecto en ' + $Nombre }
    $rutaSlash   = $carpeta.Replace('\', '/')

    $abrirDocs = if (Test-Path $inicio) {
        "- Cerebro del proyecto: [docs/00-Inicio.md]($(Get-UriArchivo $inicio)) (abre ``docs`` como boveda en Obsidian)"
    } else {
        "- Este proyecto aun no tiene ``docs/``. Ejecuta ``nuevo-proyecto.ps1 -Nombre $Nombre`` para agregarle la estructura."
    }

    $contenido = @"
---
tipo: proyecto
estado: $estado
prioridad: $prioridad
area: $area
descripcion: $descripcion
inicio: $hoy
actualizado: $hoy
ruta: "$rutaSlash"
repositorio: $($datos.repositorio)
completado: $($datos.completado)
tags: [proyecto]
---
# $Nombre

> $descripcion

## Abrir
- Carpeta: [$Nombre]($(Get-UriArchivo $carpeta))
$abrirDocs

## Relacionado
- Ideas y decisiones que conecten con este proyecto.

## Bitacora (resumen)
- ${hoy}: registrado en el segundo cerebro
"@
    Write-Texto $ficha $contenido

    # Enlace en la pagina de inicio, debajo del ultimo proyecto listado
    $paginaInicio = Join-Path $Boveda '00-Inicio.md'
    if (Test-Path $paginaInicio) {
        $lineas = [Collections.Generic.List[string]]((Read-Texto $paginaInicio) -split '\r?\n')
        $enlace = "- [[01-Proyectos/$Nombre/$Nombre|$Nombre]]"
        if (-not $lineas.Contains($enlace)) {
            $ultimo = -1
            for ($i = 0; $i -lt $lineas.Count; $i++) { if ($lineas[$i].StartsWith('- [[01-Proyectos/')) { $ultimo = $i } }
            if ($ultimo -ge 0) { $lineas.Insert($ultimo + 1, $enlace) } else { $lineas.Add($enlace) }
            Write-Texto $paginaInicio ($lineas -join "`n")
        }
    }

    # Tarjeta en el mapa general, dentro del grupo de proyectos (rejilla de 3 filas)
    $mapa = Join-Path $Boveda 'Mapa-General.canvas'
    if (Test-Path $mapa) {
        $canvas = Read-Texto $mapa | ConvertFrom-Json
        $grupo  = $canvas.nodes | Where-Object { $_.id -eq 'g-proyectos' }
        $rel    = "01-Proyectos/$Nombre/$Nombre.md"
        if ($grupo -and -not ($canvas.nodes | Where-Object { $_.file -eq $rel })) {
            $n   = @($canvas.nodes | Where-Object { $_.type -eq 'file' -and $_.file -like '01-Proyectos/*' }).Count
            $col = [math]::Floor($n / 3); $fila = $n % 3
            $nodo = [pscustomobject]@{
                id = "p-$Nombre"; type = 'file'; file = $rel
                x = [int]$grupo.x + 30 + 530 * $col; y = [int]$grupo.y + 50 + 250 * $fila
                width = 500; height = 220
            }
            $canvas.nodes = @($canvas.nodes) + $nodo
            $ancho = 560 + 530 * $col
            if ([int]$grupo.width -lt $ancho) { $grupo.width = $ancho }
            Write-Texto $mapa ($canvas | ConvertTo-Json -Depth 10)
        }
    }
    return 'creada'
}
