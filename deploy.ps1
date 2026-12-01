<#
.SYNOPSIS
  Despliegue de los clientes de aquaapp (Angular, React y Flutter) con Docker
  Compose: construye las imagenes, levanta los contenedores y espera a que
  esten sanos. Cada cliente sale por su puerto (8081, 8082 y 8083).

.DESCRIPTION
  Los clientes necesitan el backend y el servicio de autenticacion en la red
  de Docker "aquaapp-network". Arranca antes el stack del repositorio del
  backend (YYyy-tew-ZZ-UOXXXXX), que crea esa red, o usa -ConBackend para
  levantarlos desde las imagenes privadas de GHCR (requiere haber hecho
  "docker login ghcr.io" con acceso a los paquetes).

  Requisitos en el PATH: docker (con el plugin compose).

  Variables de entorno opcionales (tambien se leen de .env; ver .env.example):
    AQUAAPP_NETWORK                         nombre de la red compartida
                                            (por defecto aquaapp-network).
    ANGULAR_PORT, REACT_PORT, FLUTTER_PORT  puertos publicados en el host.

.PARAMETER Frontend
  Clientes a desplegar: angular, react, flutter o all (por defecto, los tres).
  Admite varios separados por comas: .\deploy.ps1 angular,react

.PARAMETER Down
  Detiene y elimina los contenedores en lugar de desplegar.

.PARAMETER Status
  Muestra el estado y las URL, sin cambiar nada.

.PARAMETER NoBuild
  No reconstruye las imagenes (usa las que ya existen).

.PARAMETER ConBackend
  Levanta antes backend y auth desde GHCR (docker-compose.backend.yml); con
  -Down tambien los baja.

.EXAMPLE
  .\deploy.ps1                       # despliega los tres clientes
  .\deploy.ps1 react -NoBuild        # solo React, sin reconstruir
  .\deploy.ps1 -Status               # estado y URL
  .\deploy.ps1 -Down                 # detiene los tres
#>
param(
    [Parameter(Position = 0)]
    [string[]]$Frontend = @("all"),
    [switch]$Down,
    [switch]$Status,
    [switch]$NoBuild,
    [switch]$ConBackend
)

$ErrorActionPreference = "Stop"

# Todas las rutas son relativas a la raiz del repositorio.
Set-Location -LiteralPath $PSScriptRoot

$AllServices = @("angular", "react", "flutter")
$BackendCompose = "docker-compose.backend.yml"

function Write-Step([string]$Message) {
    Write-Host "==> $Message"
}

function Stop-Deploy([string]$Message) {
    Write-Host "ERROR: $Message" -ForegroundColor Red
    exit 1
}

# Con "powershell -File" una lista "angular,react" llega como una sola cadena:
# se separa por comas/espacios y se valida a mano (con ValidateSet no valdria).
$Requested = @($Frontend | ForEach-Object { $_ -split "[,;\s]+" } | Where-Object { $_ } | ForEach-Object { $_.ToLower() })
foreach ($name in $Requested) {
    if ($name -notin ($AllServices + "all")) {
        Stop-Deploy "cliente desconocido '$name' (usa angular, react, flutter o all)."
    }
}
if (($Requested.Count -eq 0) -or ($Requested -contains "all")) { $Services = $AllServices } else { $Services = @($Requested | Select-Object -Unique) }

# docker escribe su progreso normal en stderr; no se redirige (con
# $ErrorActionPreference = "Stop" y 2>&1 PowerShell 5.1 lo trataria como error).
# El exito real se comprueba con $LASTEXITCODE.
function Invoke-Docker([string[]]$DockerArgs) {
    & docker @DockerArgs
    if ($LASTEXITCODE -ne 0) {
        Stop-Deploy "'docker $($DockerArgs -join ' ')' fallo (exit $LASTEXITCODE)."
    }
}

# Ejecuta docker en silencio y devuelve $true si termina bien. Al redirigir el
# stderr de un comando nativo, PowerShell 5.1 con "Stop" convierte cada linea en
# un error terminante aunque el comando haya hecho lo esperado: se relaja la
# preferencia solo aqui y se mira $LASTEXITCODE.
function Test-Docker([string[]]$DockerArgs) {
    $prevEap = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        & docker @DockerArgs *> $null
        return ($LASTEXITCODE -eq 0)
    } finally {
        $ErrorActionPreference = $prevEap
    }
}

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) { Stop-Deploy "falta 'docker' en el PATH." }
if (-not (Test-Docker @("compose", "version"))) { Stop-Deploy "falta el plugin 'docker compose'." }
if (-not (Test-Docker @("info"))) { Stop-Deploy "el demonio de Docker no responde (esta arrancado Docker?)." }

# Valor de una variable: entorno primero y, si no, la linea VAR=valor de .env.
function Get-EnvOrDotenv([string]$Name, [string]$Default) {
    $value = [Environment]::GetEnvironmentVariable($Name)
    if ([string]::IsNullOrEmpty($value) -and (Test-Path -LiteralPath ".env")) {
        $line = Get-Content -LiteralPath ".env" | Where-Object { $_ -match "^\s*$Name=" } | Select-Object -Last 1
        if ($line) { $value = ($line -replace "^\s*$Name=", "").Trim().Trim('"', "'") }
    }
    if ([string]::IsNullOrEmpty($value)) { return $Default }
    return $value
}

$Network = Get-EnvOrDotenv "AQUAAPP_NETWORK" "aquaapp-network"

# Puerto publicado de un servicio, tal como lo ha resuelto compose.
function Get-PublishedPort([string]$Service) {
    $prevEap = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        # Sin contenedor en marcha, "compose port" falla: se devuelve $null.
        $out = & docker compose port $Service 80 2>$null
        if ($LASTEXITCODE -ne 0 -or -not $out) { return $null }
        return (@($out)[0] -replace ".*:", "")
    } finally {
        $ErrorActionPreference = $prevEap
    }
}

function Write-Urls {
    foreach ($svc in $Services) {
        $port = Get-PublishedPort $svc
        if ($port) {
            Write-Host ("    {0,-8} -> http://localhost:{1}/aquaapp/" -f $svc, $port)
        } else {
            Write-Host ("    {0,-8} -> (no esta en marcha)" -f $svc)
        }
    }
}

if ($Status) {
    Write-Step "Estado de los clientes:"
    Invoke-Docker (@("compose", "ps", "--all") + $Services)
    Write-Host ""
    Write-Urls
    exit 0
}

if ($Down) {
    Write-Step "Deteniendo: $($Services -join ' ')"
    if ($Services.Count -eq $AllServices.Count) {
        Invoke-Docker @("compose", "down", "--remove-orphans")
    } else {
        Invoke-Docker (@("compose", "rm", "--stop", "--force") + $Services)
    }
    if ($ConBackend) {
        Write-Step "Deteniendo backend y auth..."
        Invoke-Docker @("compose", "-f", $BackendCompose, "down")
    }
    exit 0
}

if ($ConBackend) {
    Write-Step "Levantando backend y auth desde GHCR (crea la red $Network)..."
    Invoke-Docker @("compose", "-f", $BackendCompose, "up", "-d", "--wait")
}

if (-not (Test-Docker @("network", "inspect", $Network))) {
    Stop-Deploy "no existe la red '$Network'. Arranca antes el backend y auth (el compose del repositorio del backend la crea) o usa -ConBackend."
}

if ($NoBuild) { $buildFlag = "--no-build" } else { $buildFlag = "--build" }

Write-Step "Desplegando: $($Services -join ' ')"
Invoke-Docker (@("compose", "up", "-d", $buildFlag, "--wait", "--wait-timeout", "600") + $Services)

Write-Host ""
Write-Step "Clientes desplegados:"
Write-Urls
Write-Host ""
Write-Host "    Usuarios de prueba: ana / 1234 (solo lectura) y admin / admin (administrador)"
