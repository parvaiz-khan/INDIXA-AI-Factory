#Requires -Version 5.1
# Starts the full INDIXA AI Factory stack (Windows PowerShell).
$ErrorActionPreference = "Stop"
$RootDir = Split-Path -Parent $PSScriptRoot
Set-Location $RootDir

if (-not (Test-Path ".env")) {
    Write-Error "ERROR: .env not found. Run scripts/bootstrap.ps1 first."
    exit 1
}

Write-Host "==> Starting Docker infrastructure"
docker compose -f docker/docker-compose.yml --env-file .env up -d

Write-Host "==> Starting application dev servers"
Start-Process pnpm -ArgumentList "run","dev" -NoNewWindow

Write-Host "==> Stack started. Use scripts/stop.ps1 to stop everything."
