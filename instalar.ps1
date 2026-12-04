# instalar.ps1 - instala mis skills de diseno de terceros para Claude Code
# Uso (desde cualquier carpeta):
#   powershell -ExecutionPolicy Bypass -File .\mi-config-claude\instalar.ps1
#   (desde la carpeta de proyectos: Documents\Proyectos Cesar con tilde)
#
# Los plugins oficiales (Frontend Design, Design, Figma, feature-dev, etc.)
# ya estan en tu cuenta de Claude: no hace falta instalarlos aqui.

$ErrorActionPreference = 'Continue'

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
