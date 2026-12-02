# ============================================================
#  builder-lab · arranque (Windows / PowerShell)
#  Revisa tu instalación. No instala nada, no cambia nada.
#  Uso:  powershell -ExecutionPolicy Bypass -File scripts\arranque.ps1
#  O, si estás dentro del repo:  .\scripts\arranque.ps1
# ============================================================

$ErrorActionPreference = "SilentlyContinue"
$ok = 0
$faltan = 0
$pendientes = @()

function Linea { Write-Host ("-" * 60) }
function Bueno($nombre, $detalle) {
    Write-Host ("[ OK ]    {0,-14} {1}" -f $nombre, $detalle) -ForegroundColor Green
    $script:ok++
}
function Malo($nombre, $detalle) {
    Write-Host ("[ FALTA ] {0,-14} {1}" -f $nombre, $detalle) -ForegroundColor Yellow
    $script:faltan++
    $script:pendientes += "  - $nombre : $detalle"
}

Linea
Write-Host "  ARRANQUE BUILDER-LAB"
Write-Host ("  Fecha: {0}" -f (Get-Date -Format "yyyy-MM-dd HH:mm"))
Write-Host ("  Sistema: Windows {0} ({1})" -f $PSVersionTable.PSVersion, [System.Environment]::OSVersion.VersionString)
Write-Host ("  Carpeta: {0}" -f (Get-Location).Path)
Linea

# --- Git
$git = Get-Command git
if ($git) { Bueno "git" ((& git --version) 2>&1 | Select-Object -First 1) }
else { Malo "git" "no está instalado. Descárgalo en https://git-scm.com/download/win" }

# --- Node
$node = Get-Command node
if ($node) {
    $v = (& node -v)
    $major = [int](($v -replace '^v','').Split('.')[0])
    if ($major -ge 20) { Bueno "node" $v }
    else { Malo "node" "tienes $v y necesitas 20 o superior. Instala la versión LTS en https://nodejs.org" }
} else { Malo "node" "no está instalado. Descarga la versión LTS en https://nodejs.org" }

# --- npm
$npm = Get-Command npm
if ($npm) { Bueno "npm" ((& npm -v) 2>&1 | Select-Object -First 1) }
else { Malo "npm" "viene con Node. Si falta, reinstala Node desde https://nodejs.org" }

# --- GitHub CLI
$gh = Get-Command gh
if ($gh) {
    Bueno "gh" ((& gh --version) 2>&1 | Select-Object -First 1)
    & gh auth status *> $null
    if ($LASTEXITCODE -eq 0) {
        $cuenta = (& gh api user --jq .login) 2>&1
        Bueno "gh auth" "sesión iniciada como $cuenta"
    } else {
        Malo "gh auth" "no has iniciado sesión. Corre: gh auth login"
    }
} else {
    Malo "gh" "no está instalado. Corre en PowerShell: winget install --id GitHub.cli"
}

# --- Firma de Git
$n = (& git config --global user.name)
$e = (& git config --global user.email)
if ($n -and $e) { Bueno "firma git" "$n <$e>" }
else { Malo "firma git" 'falta nombre o correo. Corre: git config --global user.name "Tu Nombre" y git config --global user.email "tu@correo"' }

# --- Mentor
$claude = Get-Command claude
$codex = Get-Command codex
if ($claude) { Bueno "mentor" "Claude Code" }
elseif ($codex) { Bueno "mentor" "Codex" }
else { Malo "mentor" "no encuentro Claude Code ni Codex. Revisa la guía de instalación del programa" }

# --- VS Code
$code = Get-Command code
if ($code) { Bueno "VS Code" "comando code disponible" }
elseif (Test-Path "$env:LOCALAPPDATA\Programs\Microsoft VS Code\Code.exe") { Bueno "VS Code" "instalado (el comando 'code' no está enlazado; no es grave)" }
else { Malo "VS Code" "no está instalado. Descárgalo en https://code.visualstudio.com" }

# --- ¿Estamos dentro del repo?
if ((Test-Path "README.md") -and (Test-Path "skills")) { Bueno "repo" "estás dentro de builder-lab" }
else { Malo "repo" "no pareces estar dentro de builder-lab. Corre: cd builder-lab" }

# --- Remoto
$remote = (& git remote get-url origin) 2>&1
if ($LASTEXITCODE -eq 0 -and $remote) { Bueno "remote" $remote }
else { Malo "remote" "esta carpeta no está conectada a GitHub. Revisa: git remote -v" }

# --- Protección de secretos
if ((Test-Path ".gitignore") -and (Select-String -Path ".gitignore" -Pattern '^\.env$' -Quiet)) {
    Bueno "secretos" ".env está bloqueado por .gitignore"
} else {
    Malo "secretos" "el .gitignore no bloquea .env; avisa al facilitador antes de hacer commit"
}

Linea
if ($faltan -eq 0) {
    Write-Host ("  RESULTADO: TODO LISTO ({0} revisiones)" -f $ok) -ForegroundColor Green
    Write-Host "  Siguiente paso: escribe /arranque en tu mentor, o abre el repo en VS Code."
    Linea
    exit 0
} else {
    Write-Host ("  RESULTADO: FALTAN {0} COSAS" -f $faltan) -ForegroundColor Yellow
    Write-Host "  PENDIENTES:"
    $pendientes | ForEach-Object { Write-Host $_ }
    Write-Host ""
    Write-Host "  Copia TODO este texto y pégalo en el formulario de pre-work."
    Write-Host "  Si no sabes cómo resolverlo, el mentor te guía: escribe /arranque."
    Linea
    exit 1
}
