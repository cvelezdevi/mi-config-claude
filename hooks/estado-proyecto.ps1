# estado-proyecto.ps1 - hook SessionStart de Claude Code.
# Lee el cwd de la sesion (JSON por stdin) y, si es un proyecto de "Proyectos Cesar",
# imprime un resumen corto del estado de su cerebro (docs/). Lo impreso entra como contexto.
# Si no es un proyecto, no imprime nada. Nunca falla (exit 0 siempre).
# Fuente versionada: mi-config-claude/hooks/ (instalar.ps1 la copia a ~/.claude/hooks/).

$ErrorActionPreference = 'SilentlyContinue'
try {
    [Console]::InputEncoding = [Text.Encoding]::UTF8
    [Console]::OutputEncoding = [Text.Encoding]::UTF8
} catch {}

$utf8 = New-Object Text.UTF8Encoding($false)
function Read-Texto([string]$ruta) {
    if (Test-Path -LiteralPath $ruta) { return [IO.File]::ReadAllText($ruta, $utf8) }
    return ''
}

# 1. Carpeta de la sesion
$cwd = $null
try {
    $entrada = [Console]::In.ReadToEnd()
    if ($entrada) { $cwd = ($entrada | ConvertFrom-Json).cwd }
} catch {}
if (-not $cwd) { $cwd = (Get-Location).Path }
if (-not (Test-Path -LiteralPath $cwd)) { exit 0 }

$excluidas = @('segundo-cerebro', 'mi-config-claude', 'starter-pack')

# 2. Buscar hacia arriba la raiz del proyecto (carpeta con docs\00-Inicio.md)
$proyecto = $null
$dir = Get-Item -LiteralPath $cwd
while ($dir) {
    if (Test-Path -LiteralPath (Join-Path $dir.FullName 'docs\00-Inicio.md')) { $proyecto = $dir; break }
    if ($dir.Parent -and $dir.Parent.Name -like 'Proyectos C*sar') { break }
    $dir = $dir.Parent
}

# 3. Sin cerebro: avisar solo si es una carpeta de proyecto (hija directa de Proyectos Cesar)
if (-not $proyecto) {
    $hija = $null
    $d = Get-Item -LiteralPath $cwd
    while ($d -and $d.Parent) {
        if ($d.Parent.Name -like 'Proyectos C*sar') { $hija = $d; break }
        $d = $d.Parent
    }
    if ($hija -and ($excluidas -notcontains $hija.Name)) {
        if (Test-Path -LiteralPath (Join-Path $hija.FullName 'docs\01-Vision.md')) {
            Write-Output "[Estado del proyecto] '$($hija.Name)' usa el formato anterior del cerebro (docs/01-Vision.md...)."
        } else {
            Write-Output "[Estado del proyecto] '$($hija.Name)' no tiene cerebro (falta docs/00-Inicio.md)."
        }
        Write-Output "En tu primera respuesta de la sesion, avisalo en 1 linea y ofrece usar la skill adaptar-proyecto ('adapta este proyecto')."
    }
    exit 0
}
if ($excluidas -contains $proyecto.Name) { exit 0 }

$docs = Join-Path $proyecto.FullName 'docs'

# 4. Frontmatter de 00-Inicio.md
$inicio = Read-Texto (Join-Path $docs '00-Inicio.md')
$fm = @{}
if ($inicio -match '(?s)^---\r?\n(.*?)\r?\n---') {
    foreach ($l in ($Matches[1] -split '\r?\n')) {
        if ($l -match '^\s*([A-Za-z_]+)\s*:\s*(.*)$') { $fm[$Matches[1]] = $Matches[2].Trim().Trim('"') }
    }
}
$nombre = if ($fm['nombre']) { $fm['nombre'] } else { $proyecto.Name }
$estado = if ($fm['estado']) { $fm['estado'] } else { '?' }

# 5. Preguntas.md: avance, fase actual y propuestas del codigo
$lineas = (Read-Texto (Join-Path $docs 'Preguntas.md')) -split '\r?\n'
$total = 0; $hechas = 0; $propuestas = 0
$faseActual = $null; $pendFase = 0; $fase = $null
foreach ($l in $lineas) {
    if ($l -match '^##\s+(.*)$') { $fase = $Matches[1] -replace '^[^\p{L}]+', ''; continue }
    if ($l -match '^\s*- \[( |x|X)\] \*\*P\d+') {
        $total++
        if ($Matches[1] -ne ' ') { $hechas++ }
        elseif (-not $faseActual -or $faseActual -eq $fase) { $faseActual = $fase; $pendFase++ }
    }
    if ($l -match 'Propuesta \(del c') { $propuestas++ }
}
$pct = if ($total -gt 0) { [int][Math]::Round(100 * $hechas / $total) } elseif ($fm['completado']) { $fm['completado'] } else { 0 }

# 6. PLAN.md: tareas abiertas
$planAbiertas = ([regex]::Matches((Read-Texto (Join-Path $docs 'PLAN.md')), '(?m)^\s*- \[ \]')).Count

# 7. Siguientes pasos sin marcar (seccion "Siguientes" de 00-Inicio)
$pasos = @()
if ($inicio -match '(?s)\n##[^\n]*Siguientes[^\n]*\n(.*?)(\n## |\z)') {
    foreach ($l in ($Matches[1] -split '\r?\n')) {
        if ($l -match '^\s*(- \[ \]|\d+\.)\s+(.+)$') {
            $t = $Matches[2].Trim()
            if ($t -and $t -notmatch '^\s*$') { $pasos += $t }
        }
    }
}

# 8. Dias desde la ultima actualizacion
$dias = $null
if ($fm['actualizado']) {
    try { $dias = [int]((Get-Date) - [datetime]::Parse($fm['actualizado'])).TotalDays } catch {}
}

# 9. Salida (corta)
$out = @()
$out += "[Estado del proyecto '$nombre'] estado: $estado | cerebro: $pct % ($hechas/$total preguntas)"
if ($faseActual) { $out += "- Fase actual: $faseActual ($pendFase preguntas pendientes)" }
else { $out += "- Todas las preguntas respondidas." }
if ($propuestas -gt 0) { $out += "- $propuestas propuestas deducidas del codigo esperan confirmacion." }
if ($planAbiertas -gt 0) { $out += "- docs/PLAN.md: $planAbiertas tareas abiertas." }
if ($pasos.Count -gt 0) { $out += "- Siguientes pasos: " + (($pasos | Select-Object -First 3) -join ' / ') }
if ($dias -ne $null -and $dias -gt 14) { $out += "- Sin actualizar hace $dias dias." }
$out += "En tu primera respuesta de la sesion, muestra este estado en 1-2 lineas y sugiere el siguiente paso (p. ej. 'completa el proyecto' si hay preguntas pendientes de la fase actual, o 'sigue con docs/PLAN.md' si hay tareas abiertas)."
Write-Output ($out -join "`n")
exit 0
