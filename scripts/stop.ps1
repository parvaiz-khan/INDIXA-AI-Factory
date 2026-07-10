#Requires -Version 5.1
# Stops the full INDIXA AI Factory stack (Windows PowerShell).
$ErrorActionPreference = "Stop"
$RootDir = Split-Path -Parent $PSScriptRoot
Set-Location $RootDir

Write-Host "==> Stopping Docker infrastructure"
docker compose -f docker/docker-compose.yml --env-file .env down

Write-Host "==> Stack stopped. Data volumes are preserved (see docker/docker-compose.yml volumes)."
Write-Host "==> To also remove volumes: docker compose -f docker/docker-compose.yml down -v"
