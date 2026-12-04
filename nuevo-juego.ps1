# nuevo-juego.ps1 - crea un proyecto de juego nuevo con Claude Code Game Studios
# Uso (desde la carpeta de proyectos, Documents\Proyectos Cesar con tilde):
#   powershell -ExecutionPolicy Bypass -File .\mi-config-claude\nuevo-juego.ps1 -Nombre mi-juego
#
# El juego se crea junto a este repositorio, en la misma carpeta de proyectos.
#
# Game Studios es una PLANTILLA por proyecto (49 agentes, 75 skills, 15 hooks):
# cada juego es una copia propia. No se instala de forma global.
# Fuente: https://github.com/Donchitos/Claude-Code-Game-Studios (licencia MIT)

param(
    [Parameter(Mandatory = $true)][string]$Nombre,
    # Por defecto: la carpeta que contiene a mi-config-claude (tu carpeta de proyectos)
    [string]$Carpeta = (Split-Path $PSScriptRoot -Parent)
)

foreach ($req in 'git', 'python') {
    if (-not (Get-Command $req -ErrorAction SilentlyContinue)) {
        Write-Host "Falta $req. Instalalo y vuelve a ejecutar este script." -ForegroundColor Red
        exit 1
    }
}

$destino = Join-Path $Carpeta $Nombre
if (Test-Path $destino) {
    Write-Host "Ya existe $destino. Elige otro nombre." -ForegroundColor Red
    exit 1
}

New-Item -ItemType Directory -Force $Carpeta | Out-Null
git clone https://github.com/Donchitos/Claude-Code-Game-Studios.git $destino
if ($LASTEXITCODE -ne 0) { Write-Host "No se pudo clonar la plantilla." -ForegroundColor Red; exit 1 }

# Desvincula la plantilla original para que el juego sea un proyecto tuyo
git -C $destino remote rename origin plantilla

# Registra el juego en el segundo cerebro (si esta en la carpeta de proyectos)
. "$PSScriptRoot\lib-proyectos.ps1"
if ((Split-Path $destino -Parent) -eq $RaizProyectos) {
    $ficha = Register-Proyecto -Nombre $Nombre -Area 'juegos'
    Write-Host "Ficha en el segundo cerebro: $ficha"
}

Write-Host ""
Write-Host "Listo: $destino" -ForegroundColor Green
Write-Host "Abre esa carpeta en Claude (la raiz, donde esta CLAUDE.md) y escribe /start o /prototype con tu idea."
