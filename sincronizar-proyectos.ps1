# sincronizar-proyectos.ps1 - revisa todas las carpetas de proyectos y actualiza el
# segundo cerebro: crea la ficha de los proyectos nuevos y copia el estado, la prioridad
# y la descripcion desde docs/00-Inicio.md de cada proyecto.
#
# Uso (desde la carpeta de proyectos, Documents\Proyectos Cesar con tilde):
#   powershell -ExecutionPolicy Bypass -File .\mi-config-claude\sincronizar-proyectos.ps1

. "$PSScriptRoot\lib-proyectos.ps1"

$resultados = foreach ($dir in Get-ChildItem $RaizProyectos -Directory | Where-Object { -not $_.Name.StartsWith('.') }) {
    if ($dir.Name -eq 'segundo-cerebro') { continue }
    $r = Register-Proyecto -Nombre $dir.Name
    [pscustomobject]@{
        Proyecto = $dir.Name
        Ficha    = $r
        Docs     = if (Test-Path (Join-Path $dir.FullName 'docs\00-Inicio.md')) { 'si' } else { 'no' }
    }
}

$resultados | Format-Table -AutoSize
$sinDocs = @($resultados | Where-Object { $_.Docs -eq 'no' })
if ($sinDocs.Count) {
    Write-Host "Sin docs/: $($sinDocs.Proyecto -join ', ')" -ForegroundColor Yellow
    Write-Host "Para darles el formato: doble clic en 'Adaptar proyecto.cmd' de la carpeta de proyectos."
}
