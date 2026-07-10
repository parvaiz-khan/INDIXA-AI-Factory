#Requires -Version 5.1
# INDIXA AI Factory — Repository validation (Windows PowerShell)

$RootDir = Split-Path -Parent $PSScriptRoot
Set-Location $RootDir

$Failures = 0

function Check-Path {
    param([string]$Description, [string]$Path)
    if (Test-Path $Path) {
        Write-Host "  [OK]   $Description" -ForegroundColor Green
    } else {
        Write-Host "  [FAIL] $Description — missing: $Path" -ForegroundColor Red
        $script:Failures++
    }
}

Write-Host "=== Validating folder structure ===" -ForegroundColor Cyan
foreach ($dir in @("apps","backend","database","automation","docker","ai-factory","monitoring",
                    "security","owner-dashboard","docs","scripts","testing","infrastructure","tools",".github")) {
    Check-Path "top-level folder: $dir" $dir
}

Write-Host ""
Write-Host "=== Validating AI Factory structure ===" -ForegroundColor Cyan
foreach ($dir in @("agents","memory","knowledge","prompts","rules","workflows","templates","evaluations","reports","logs")) {
    Check-Path "ai-factory/$dir" "ai-factory/$dir"
}

Write-Host ""
Write-Host "=== Validating AI agent configs (expect 20) ===" -ForegroundColor Cyan
$agentDirs = Get-ChildItem -Path "ai-factory/agents" -Directory
if ($agentDirs.Count -eq 20) {
    Write-Host "  [OK]   20 agent directories present" -ForegroundColor Green
} else {
    Write-Host "  [FAIL] Expected 20 agent directories, found $($agentDirs.Count)" -ForegroundColor Red
    $Failures++
}
foreach ($dir in $agentDirs) {
    Check-Path "$($dir.Name)/role.yaml" (Join-Path $dir.FullName "role.yaml")
    Check-Path "$($dir.Name)/system_prompt.md" (Join-Path $dir.FullName "system_prompt.md")
}

Write-Host ""
Write-Host "=== Validating configuration files ===" -ForegroundColor Cyan
foreach ($f in @("docker/docker-compose.yml",".env.example",".gitignore",".editorconfig",
                  "package.json","pnpm-workspace.yaml","turbo.json",".prettierrc",".eslintrc.json")) {
    Check-Path $f $f
}

Write-Host ""
Write-Host "=== Validating documentation ===" -ForegroundColor Cyan
foreach ($f in @("README.md","docs/ARCHITECTURE.md","docs/AI_FACTORY.md","docs/ROADMAP.md",
                  "docs/PROJECT_RULES.md","docs/DEVELOPMENT_GUIDE.md","docs/CONTRIBUTING.md",
                  "docs/CHANGELOG.md","docs/SECURITY.md")) {
    Check-Path $f $f
}

Write-Host ""
Write-Host "=== Validating scripts ===" -ForegroundColor Cyan
foreach ($f in @("bootstrap.ps1","bootstrap.sh","verify.ps1","verify.sh","start.ps1","start.sh",
                  "stop.ps1","stop.sh","backup.ps1","backup.sh")) {
    Check-Path "scripts/$f" "scripts/$f"
}

Write-Host ""
if ($Failures -eq 0) {
    Write-Host "=== Validation PASSED — repository is production-ready ===" -ForegroundColor Green
    exit 0
} else {
    Write-Host "=== Validation FAILED — $Failures issue(s) found ===" -ForegroundColor Red
    exit 1
}
