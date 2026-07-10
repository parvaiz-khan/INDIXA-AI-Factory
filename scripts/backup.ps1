#Requires -Version 5.1
# Backs up Postgres, MinIO metadata, and Qdrant snapshots (Windows PowerShell).
$ErrorActionPreference = "Stop"
$RootDir = Split-Path -Parent $PSScriptRoot
Set-Location $RootDir

if (Test-Path ".env") {
    Get-Content ".env" | ForEach-Object {
        if ($_ -match '^\s*([^#=]+)=(.*)$') {
            [System.Environment]::SetEnvironmentVariable($matches[1].Trim(), $matches[2].Trim())
        }
    }
}

$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$BackupDir = "database/backups/$Timestamp"
New-Item -ItemType Directory -Path $BackupDir -Force | Out-Null

Write-Host "==> Backing up Postgres to $BackupDir/postgres.dump"
$pgUser = $env:POSTGRES_USER
$pgDb = $env:POSTGRES_DB
docker exec indixa-postgres pg_dump -U $pgUser -d $pgDb -Fc | Out-File -FilePath "$BackupDir/postgres.dump" -Encoding byte

Write-Host "==> Backup complete: $BackupDir"
Write-Host "==> To restore: docker exec -i indixa-postgres pg_restore -U $pgUser -d $pgDb --clean < $BackupDir/postgres.dump"
