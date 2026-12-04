# nuevo-proyecto.ps1 - crea un proyecto con su propio "cerebro" (docs/) y lo registra
# en el segundo cerebro central.
#
# Uso (desde la carpeta de proyectos, Documents\Proyectos Cesar con tilde):
#   powershell -ExecutionPolicy Bypass -File .\mi-config-claude\nuevo-proyecto.ps1 -Nombre mi-app
#
# Si la carpeta ya existe, solo agrega los archivos de la plantilla que falten:
# nunca sobrescribe nada tuyo.

param(
    [Parameter(Mandatory = $true)][string]$Nombre,
    [string]$Area = 'desarrollo',
    [switch]$SinGit
)

. "$PSScriptRoot\lib-proyectos.ps1"

if ($Nombre -notmatch '^[A-Za-z0-9][A-Za-z0-9._-]*$') {
    Write-Host "Usa un nombre sin espacios ni tildes, por ejemplo: mi-app, tienda-online, juego2" -ForegroundColor Red
    exit 1
}
if ($Nombre -in 'segundo-cerebro', 'mi-config-claude') {
    Write-Host "$Nombre es una carpeta del sistema. Elige otro nombre." -ForegroundColor Red
    exit 1
}

$plantilla = Join-Path $PSScriptRoot 'plantilla-proyecto'
$destino   = Join-Path $RaizProyectos $Nombre
$existia   = Test-Path $destino
$hoy       = Get-Date -Format 'yyyy-MM-dd'

$creados = 0; $omitidos = 0
foreach ($f in Get-ChildItem $plantilla -Recurse -File -Force) {
    $rel    = $f.FullName.Substring($plantilla.Length + 1)
    $target = Join-Path $destino $rel
    if (Test-Path $target) { $omitidos++; continue }
    $texto = (Read-Texto $f.FullName).Replace('{{NOMBRE}}', $Nombre).Replace('{{FECHA}}', $hoy).Replace('{{RUTA}}', $destino)
    if (-not $existia -and $rel -eq 'docs\00-Inicio.md') { $texto = Set-Propiedad $texto 'area' $Area }
    Write-Texto $target $texto
    $creados++
}

if (-not $existia -and -not $SinGit -and (Get-Command git -ErrorAction SilentlyContinue)) {
    git init -b main -q $destino
}

$ficha = Register-Proyecto -Nombre $Nombre -Area $Area

Write-Host ""
if ($existia) { Write-Host "Proyecto existente: $destino" -ForegroundColor Green }
else          { Write-Host "Proyecto creado: $destino" -ForegroundColor Green }
Write-Host "  Archivos de la plantilla agregados: $creados (ya existian: $omitidos)"
Write-Host "  Ficha en el segundo cerebro: $ficha"
Write-Host ""
Write-Host "Siguiente paso: abre la carpeta en Claude y escribe 'completa el proyecto' (o 'adapta este proyecto' si ya tenia codigo)."
Write-Host "Para verlo visualmente: en Obsidian, 'Open folder as vault' -> $destino\docs"
