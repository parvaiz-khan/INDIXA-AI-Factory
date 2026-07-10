#Requires -Version 5.1
# INDIXA AI Factory — Bootstrap (Windows PowerShell)
# Idempotent: safe to re-run.

$ErrorActionPreference = "Stop"
$RootDir = Split-Path -Parent $PSScriptRoot
Set-Location $RootDir

Write-Host "=== INDIXA AI Factory Bootstrap ===" -ForegroundColor Cyan

# 1. Environment file
if (-not (Test-Path ".env")) {
    Write-Host "==> Creating .env from .env.example (EDIT THIS BEFORE PRODUCTION USE)" -ForegroundColor Yellow
    Copy-Item ".env.example" ".env"
} else {
    Write-Host "==> .env already exists, leaving as-is"
}

# 2. Tooling checks
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Error "docker is required but not installed."; exit 1
}
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Error "node is required but not installed."; exit 1
}
if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
    Write-Host "==> pnpm not found, installing via corepack"
    corepack enable
    corepack prepare pnpm@9.1.0 --activate
}

# 3. Install dependencies
Write-Host "==> Installing dependencies (pnpm install)"
pnpm install

# 4. Bring up infrastructure
Write-Host "==> Starting Docker infrastructure"
docker compose -f docker/docker-compose.yml --env-file .env up -d

# 5. Wait for Postgres
Write-Host "==> Waiting for Postgres to become healthy"
for ($i = 0; $i -lt 30; $i++) {
    $status = docker inspect --format='{{.State.Health.Status}}' indixa-postgres 2>$null
    if ($status -eq "healthy") {
        Write-Host "==> Postgres is healthy"
        break
    }
    Start-Sleep -Seconds 2
}

# 6. Migrations + seeds
Write-Host "==> Running database migrations"
bash database/migrations/run.sh

Write-Host "==> Seeding database"
bash database/seeds/run.sh

# 7. Validate
Write-Host "==> Running validation"
& "$PSScriptRoot\verify.ps1"

Write-Host ""
Write-Host "=== Bootstrap complete ===" -ForegroundColor Green
Write-Host "n8n:          http://localhost:5678"
Write-Host "pgAdmin:      http://localhost:5050"
Write-Host "Open WebUI:   http://localhost:3010"
Write-Host "Dozzle logs:  http://localhost:8888"
Write-Host "Uptime Kuma:  http://localhost:3011"
Write-Host "Grafana:      http://localhost:3030"
Write-Host "MinIO:        http://localhost:9001"
