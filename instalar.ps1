# instalar.ps1 - deja Claude Code configurado en esta PC
#   1. Mis skills propias        -> ~/.claude/skills
#   2. Mis instrucciones (CLAUDE.md global y de la carpeta de proyectos)
#   3. Skills de diseno de terceros (con npx)
#
# Uso (desde la carpeta de proyectos, Documents\Proyectos Cesar con tilde):
#   powershell -ExecutionPolicy Bypass -File .\mi-config-claude\instalar.ps1
#   powershell -ExecutionPolicy Bypass -File .\mi-config-claude\instalar.ps1 -SoloPropias
#
# Los plugins oficiales (Frontend Design, Design, Figma, feature-dev, etc.)
# ya estan en tu cuenta de Claude: no hace falta instalarlos aqui.

param([switch]$SoloPropias)

$ErrorActionPreference = 'Continue'
$raiz       = Split-Path $PSScriptRoot -Parent
$claudeHome = Join-Path $HOME '.claude'

# --- 1. Skills propias --------------------------------------------------------
Write-Host "=== Mis skills ===" -ForegroundColor Cyan
$destSkills = Join-Path $claudeHome 'skills'
New-Item -ItemType Directory -Force $destSkills | Out-Null
foreach ($s in Get-ChildItem (Join-Path $PSScriptRoot 'skills') -Directory) {
    $d = Join-Path $destSkills $s.Name
    if (Test-Path $d) { Remove-Item -Recurse -Force $d }
    Copy-Item -Recurse $s.FullName $d
    Write-Host "  $($s.Name)"
}

# --- 2. Instrucciones (con copia de seguridad si ya habia otras) ---------------
Write-Host "=== Instrucciones CLAUDE.md ===" -ForegroundColor Cyan
$copias = @(
    @{ Desde = Join-Path $PSScriptRoot 'claude\CLAUDE-global.md'; Hacia = Join-Path $claudeHome 'CLAUDE.md' },
    @{ Desde = Join-Path $PSScriptRoot 'claude\CLAUDE-raiz.md';   Hacia = Join-Path $raiz 'CLAUDE.md' }
)
foreach ($c in $copias) {
    if ((Test-Path $c.Hacia) -and ((Get-FileHash $c.Hacia).Hash -ne (Get-FileHash $c.Desde).Hash)) {
        Copy-Item $c.Hacia "$($c.Hacia).bak" -Force
        Write-Host "  copia de seguridad: $($c.Hacia).bak"
    }
    Copy-Item $c.Desde $c.Hacia -Force
    Write-Host "  $($c.Hacia)"
}

if ($SoloPropias) { Write-Host "Listo (solo configuracion propia)." -ForegroundColor Green; exit 0 }

# --- 3. Skills de terceros ----------------------------------------------------
Write-Host "=== Skills de terceros ===" -ForegroundColor Cyan
if (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
    Write-Host "Falta Node.js. Instalalo desde https://nodejs.org y vuelve a ejecutar este script." -ForegroundColor Red
    exit 1
}

# Repositorios de skills de terceros (revisa cada uno en GitHub antes de instalar)
$skills = @(
    @{ Nombre = 'Impeccable (Paul Bakaus)';    Repo = 'pbakaus/impeccable' },
    @{ Nombre = 'UI UX Pro Max';               Repo = 'nextlevelbuilder/ui-ux-pro-max-skill' },
    @{ Nombre = 'Taste Skill';                 Repo = 'Leonxlnx/taste-skill' },
    @{ Nombre = 'Skills de Emil Kowalski';     Repo = 'emilkowalski/skills' }
)

$fallidas = @()

foreach ($s in $skills) {
    Write-Host ""
    Write-Host "=== Instalando $($s.Nombre) ($($s.Repo)) ===" -ForegroundColor Cyan

    # Intento 1: global (todos tus proyectos) y solo para Claude Code
    npx --yes skills add $s.Repo --global --agent claude-code
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Reintentando en modo interactivo: elige 'Claude Code' y 'global'." -ForegroundColor Yellow
        npx --yes skills add $s.Repo
        if ($LASTEXITCODE -ne 0) { $fallidas += $s.Nombre }
    }
}

Write-Host ""
if ($fallidas.Count -eq 0) {
    Write-Host "Listo. Cierra y vuelve a abrir Claude para que cargue las skills." -ForegroundColor Green
} else {
    Write-Host "No se pudieron instalar: $($fallidas -join ', ')" -ForegroundColor Red
    Write-Host "Copia el error de arriba y pegalo en Claude para resolverlo."
}
