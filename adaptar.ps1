# adaptar.ps1 - adapta al formato estandar un proyecto copiado en la carpeta de proyectos.
# Lo usa "Adaptar proyecto.cmd". Lista las carpetas sin docs/00-Inicio.md y te deja elegir una.

. "$PSScriptRoot\lib-proyectos.ps1"

function Get-NombreSugerido([string]$n) {
    $s = $n.Normalize([Text.NormalizationForm]::FormD)
    $s = -join ($s.ToCharArray() | Where-Object { [Globalization.CharUnicodeInfo]::GetUnicodeCategory($_) -ne 'NonSpacingMark' })
    $s = ($s.ToLower() -replace '[^a-z0-9._-]+', '-').Trim('-', '.')
    if (-not $s) { $s = 'proyecto' }
    return $s
}

$pendientes = @(Get-ChildItem $RaizProyectos -Directory | Where-Object {
    $_.Name -notlike '.*' -and $_.Name -notin 'segundo-cerebro', 'mi-config-claude', 'starter-pack' -and
    -not (Test-Path (Join-Path $_.FullName 'docs\00-Inicio.md'))
})

Write-Host ""
Write-Host " ADAPTAR UN PROYECTO QUE YA TENIAS" -ForegroundColor Cyan
if ($pendientes.Count -eq 0) {
    Write-Host " No hay carpetas por adaptar. Copia tu proyecto en:"
    Write-Host " $RaizProyectos"
    Write-Host " y vuelve a hacer doble clic."
    exit 0
}

for ($i = 0; $i -lt $pendientes.Count; $i++) { Write-Host ("  {0}. {1}" -f ($i + 1), $pendientes[$i].Name) }
Write-Host ""
$n = "$(Read-Host " Escribe el numero del proyecto")".Trim()
if ($n -notmatch '^\d+$' -or [int]$n -lt 1 -or [int]$n -gt $pendientes.Count) { Write-Host " Numero no valido." -ForegroundColor Red; exit 1 }
$p = $pendientes[[int]$n - 1]

if ($p.Name -notmatch '^[A-Za-z0-9][A-Za-z0-9._-]*$') {
    $sugerido = Get-NombreSugerido $p.Name
    Write-Host ""
    Write-Host " El nombre '$($p.Name)' tiene espacios, tildes u otros simbolos." -ForegroundColor Yellow
    $r = "$(Read-Host " Renombrar la carpeta a '$sugerido'? (S/N)")".Trim()
    if ($r -notmatch '^[sS]') { Write-Host " Renombrala a mano (sin espacios ni tildes) y vuelve a hacer doble clic."; exit 1 }
    if (Test-Path (Join-Path $RaizProyectos $sugerido)) { Write-Host " Ya existe una carpeta '$sugerido'. Renombrala a mano." -ForegroundColor Red; exit 1 }
    Rename-Item $p.FullName $sugerido
    $p = Get-Item (Join-Path $RaizProyectos $sugerido)
    Write-Host " Renombrada a $sugerido" -ForegroundColor Green
}

& "$PSScriptRoot\nuevo-proyecto.ps1" -Nombre $p.Name -SinGit
Set-Clipboard -Value 'adapta este proyecto'
Start-Process explorer $p.FullName
Write-Host ""
Write-Host " AHORA:" -ForegroundColor Cyan
Write-Host "  1. Abre la app Claude > pestana Code > nueva sesion."
Write-Host "  2. Elige la carpeta: $($p.FullName)"
Write-Host "  3. Pega con Ctrl+V (ya copie 'adapta este proyecto') y pulsa Enter."
Write-Host "     Claude analiza el codigo, llena lo que pueda y te pregunta el resto."