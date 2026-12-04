# instalar.ps1 - deja Claude Code configurado en esta PC
#   1. Mis skills propias        -> ~/.claude/skills   y mis agentes -> ~/.claude/agents
#   2. Mis instrucciones (CLAUDE.md global y de la carpeta de proyectos)
#   3. Skills de negocio revisadas (marketing, estrategia, mentor)
#   4. Skills de diseno de terceros (con npx)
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

# Mis agentes (subagentes globales: documentador, qa-tester, ui-reviewer)
$destAgentes = Join-Path $claudeHome 'agents'
New-Item -ItemType Directory -Force $destAgentes | Out-Null
foreach ($a in Get-ChildItem (Join-Path $PSScriptRoot 'agentes') -Filter *.md) {
    Copy-Item $a.FullName (Join-Path $destAgentes $a.Name) -Force
    Write-Host "  agente: $($a.BaseName)"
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

# Accesos directos de doble clic y la guia EMPEZAR-AQUI en la carpeta de proyectos
foreach ($l in Get-ChildItem (Join-Path $PSScriptRoot 'lanzadores') -File) {
    Copy-Item $l.FullName (Join-Path $raiz $l.Name) -Force
    Write-Host "  $(Join-Path $raiz $l.Name)"
}

# Hook de inicio de sesion: aviso automatico del estado del proyecto
Write-Host "=== Aviso de estado al abrir un proyecto ===" -ForegroundColor Cyan
$destHooks = Join-Path $claudeHome 'hooks'
New-Item -ItemType Directory -Force $destHooks | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'hooks\estado-proyecto.ps1') (Join-Path $destHooks 'estado-proyecto.ps1') -Force
$settingsPath = Join-Path $claudeHome 'settings.json'
$utf8SinBom = New-Object Text.UTF8Encoding($false)
$settings = $null
if (Test-Path $settingsPath) {
    try { $settings = [IO.File]::ReadAllText($settingsPath, $utf8SinBom) | ConvertFrom-Json }
    catch { Write-Host "  settings.json no es JSON valido: no se toca." -ForegroundColor Yellow; $settings = 'error' }
}
if ($settings -ne 'error') {
    $rawSettings = if (Test-Path $settingsPath) { [IO.File]::ReadAllText($settingsPath, $utf8SinBom) } else { '' }
    if ($rawSettings -match 'estado-proyecto\.ps1') {
        Write-Host "  ya configurado en $settingsPath"
    } else {
        if (-not $settings) { $settings = New-Object PSObject }
        if (-not $settings.hooks) { $settings | Add-Member -NotePropertyName hooks -NotePropertyValue (New-Object PSObject) -Force }
        $ruta = ((Join-Path $destHooks 'estado-proyecto.ps1') -replace '\\', '/')
        $entrada = [pscustomobject]@{ hooks = @([pscustomobject]@{
            type = 'command'
            command = "powershell -NoProfile -ExecutionPolicy Bypass -File `"$ruta`""
            timeout = 15 }) }
        $lista = @()
        if ($settings.hooks.SessionStart) { $lista = @($settings.hooks.SessionStart) }
        $lista += $entrada
        $settings.hooks | Add-Member -NotePropertyName SessionStart -NotePropertyValue $lista -Force
        if (Test-Path $settingsPath) { Copy-Item $settingsPath "$settingsPath.bak" -Force }
        [IO.File]::WriteAllText($settingsPath, ($settings | ConvertTo-Json -Depth 20), $utf8SinBom)
        Write-Host "  hook SessionStart agregado a $settingsPath"
    }
}

if ($SoloPropias) { Write-Host "Listo (solo configuracion propia)." -ForegroundColor Green; exit 0 }

# --- 3. Skills de negocio (revisadas y fijadas a una version concreta) ---------
# Revisadas el 2026-12-04 (articulo de Snyk "top 8 Claude skills para fundadores").
# Para actualizar una: revisa los cambios en GitHub y cambia su Sha.
Write-Host "=== Skills de negocio ===" -ForegroundColor Cyan
$negocio = @(
    @{ Repo = 'coreyhaines31/marketingskills'; Sha = '68882ca594fc09dccb6385118df4b06ded66a26e'; Base = 'skills'
       Skills = 'copywriting','copy-editing','cro','pricing','launch','marketing-plan','customer-research','competitors',
                'seo-audit','ai-seo','onboarding','signup','offers','emails','product-marketing','marketing-psychology','content-strategy' },
    @{ Repo = 'wondelai/skills'; Sha = '436074a61568d7805e94607bdedec4a73784a6da'; Base = ''
       Skills = 'mom-test','jobs-to-be-done','lean-startup','hundred-million-offers','storybrand-messaging','obviously-awesome',
                'crossing-the-chasm','hooked-ux','continuous-discovery','blue-ocean-strategy','lean-analytics',
                'monetizing-innovation','design-sprint','one-page-marketing','inspired-product','made-to-stick' },
    @{ Repo = 'alexdcd/Mafia-Claude-Skills'; Sha = '1d6b20b07ee07c38e91263ba56aab019801dcbb2'; Base = 'skills'
       Skills = 'landing-page-mastery' },
    @{ Repo = 'alirezarezvani/claude-skills'; Sha = '40b19f35dbeb989f87fae219f700cbc7af635a61'; Base = 'c-level-advisor/executive-mentor/skills'
       Skills = 'executive-mentor','challenge','stress-test','hard-call','board-prep','postmortem' }
)
$tmp = Join-Path $env:TEMP 'skills-negocio'
foreach ($r in $negocio) {
    $dir = Join-Path $tmp ($r.Repo -replace '/','_')
    if (Test-Path $dir) { Remove-Item -Recurse -Force $dir }
    git init -q $dir
    git -C $dir fetch -q --depth 1 "https://github.com/$($r.Repo).git" $r.Sha
    git -C $dir checkout -q FETCH_HEAD
    if ($LASTEXITCODE -ne 0) { Write-Host "  No se pudo descargar $($r.Repo)" -ForegroundColor Red; continue }
    foreach ($n in $r.Skills) {
        $src = if ($r.Base) { Join-Path (Join-Path $dir $r.Base) $n } else { Join-Path $dir $n }
        if (-not (Test-Path (Join-Path $src 'SKILL.md'))) { Write-Host "  falta $n en $($r.Repo)" -ForegroundColor Yellow; continue }
        $d = Join-Path $destSkills $n
        if (Test-Path $d) { Remove-Item -Recurse -Force $d }
        Copy-Item -Recurse $src $d
    }
    Write-Host "  $($r.Repo): $($r.Skills.Count) skills"
}
Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue

# --- 4. Skills de diseno de terceros (con npx) -----------------------------------
Write-Host "=== Skills de diseno ===" -ForegroundColor Cyan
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
