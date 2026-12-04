# adaptar.ps1 - adapta al formato estandar un proyecto copiado en la carpeta de proyectos.
# Lo usa "Adaptar proyecto.cmd". Lista las carpetas sin docs/00-Inicio.md y te deja elegir una.

. "$PSScriptRoot\lib-proyectos.ps1"

$pendientes = @(Get-ChildItem $RaizProyectos -Directory | Where-Object {
    $_.Name -notlike '.*' -and $_.Name -notin 'segundo-cerebro', 'mi-config-claude' -and
    -not (Test-Path (Join-Path $_.FullName 'docs\00-Inicio.md'))
})

Write-Host ""
Write-Host " ADAPTAR UN PROYECTO QUE YA TENIAS" -ForegroundColor Cyan
if ($pendientes.Count -eq 0) {
    Write-Host " Todas las carpetas ya tienen el formato. Copia tu proyecto en:"
    Write-Host " $RaizProyectos"
    Write-Host " y vuelve a hacer doble clic."
    exit 0
}

for ($i = 0; $i -lt $pendientes.Count; $i++) { Write-Host ("  {0}. {1}" -f ($i + 1), $pendientes[$i].Name) }
Write-Host ""
$n = Read-Host " Escribe el numero del proyecto"
if ($n -notmatch '^\d+$' -or [int]$n -lt 1 -or [int]$n -gt $pendientes.Count) { Write-Host " Numero no valido." -ForegroundColor Red; exit 1 }
$p = $pendientes[[int]$n - 1]

if ($p.Name -notmatch '^[A-Za-z0-9][A-Za-z0-9._-]*$') {
    Write-Host ""
    Write-Host " El nombre '$($p.Name)' tiene espacios, tildes u otros simbolos." -ForegroundColor Yellow
    Write-Host " Renombra la carpeta (por ejemplo: mi-proyecto) y vuelve a hacer doble clic."
    exit 1
}

& "$PSScriptRoot\nuevo-proyecto.ps1" -Nombre $p.Name
Start-Process explorer $p.FullName
Write-Host ""
Write-Host " AHORA: abre la app Claude, pestana Code, nueva sesion, elige la carpeta" -ForegroundColor Cyan
Write-Host " $($p.FullName)"
Write-Host " y escribe: adapta este proyecto"