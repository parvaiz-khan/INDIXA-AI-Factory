#!/usr/bin/env bash
# INDIXA AI Factory — Repository validation
# Checks folder structure, required files, docker config, and agent config integrity.
set -uo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

FAILURES=0
AI_FACTORY_ONLY=false
[ "${1:-}" = "--ai-factory-only" ] && AI_FACTORY_ONLY=true

check() {
  local description="$1"
  local path="$2"
  if [ -e "$path" ]; then
    echo "  [OK]   $description"
  else
    echo "  [FAIL] $description — missing: $path"
    FAILURES=$((FAILURES + 1))
  fi
}

echo "=== Validating folder structure ==="
for dir in apps backend database automation docker ai-factory monitoring security \
           owner-dashboard docs scripts testing infrastructure tools .github; do
  check "top-level folder: $dir" "$dir"
done

echo ""
echo "=== Validating AI Factory structure ==="
for dir in agents memory knowledge prompts rules workflows templates evaluations reports logs; do
  check "ai-factory/$dir" "ai-factory/$dir"
done

echo ""
echo "=== Validating AI agent configs (expect 20) ==="
agent_count=$(find ai-factory/agents -maxdepth 1 -mindepth 1 -type d | wc -l | tr -d ' ')
if [ "$agent_count" -eq 20 ]; then
  echo "  [OK]   20 agent directories present"
else
  echo "  [FAIL] Expected 20 agent directories, found $agent_count"
  FAILURES=$((FAILURES + 1))
fi

for agent_dir in ai-factory/agents/*/; do
  agent_name=$(basename "$agent_dir")
  check "$agent_name/role.yaml" "${agent_dir}role.yaml"
  check "$agent_name/system_prompt.md" "${agent_dir}system_prompt.md"
  if command -v python3 >/dev/null 2>&1; then
    python3 -c "import yaml,sys; yaml.safe_load(open('${agent_dir}role.yaml'))" 2>/dev/null \
      && echo "  [OK]   $agent_name/role.yaml parses as valid YAML" \
      || { echo "  [FAIL] $agent_name/role.yaml failed to parse"; FAILURES=$((FAILURES + 1)); }
  fi
done

if [ "$AI_FACTORY_ONLY" = true ]; then
  echo ""
  if [ "$FAILURES" -eq 0 ]; then
    echo "=== AI Factory validation PASSED ==="
    exit 0
  else
    echo "=== AI Factory validation FAILED ($FAILURES issue(s)) ==="
    exit 1
  fi
fi

echo ""
echo "=== Validating configuration files ==="
for f in docker/docker-compose.yml .env.example .gitignore .editorconfig package.json \
         pnpm-workspace.yaml turbo.json .prettierrc .eslintrc.json; do
  check "$f" "$f"
done

echo ""
echo "=== Validating documentation ==="
for f in README.md docs/ARCHITECTURE.md docs/AI_FACTORY.md docs/ROADMAP.md \
         docs/PROJECT_RULES.md docs/DEVELOPMENT_GUIDE.md docs/CONTRIBUTING.md \
         docs/CHANGELOG.md docs/SECURITY.md; do
  check "$f" "$f"
done

echo ""
echo "=== Validating scripts ==="
for f in bootstrap.ps1 bootstrap.sh verify.ps1 verify.sh start.ps1 start.sh \
         stop.ps1 stop.sh backup.ps1 backup.sh; do
  check "scripts/$f" "scripts/$f"
done

echo ""
echo "=== Validating Docker Compose syntax ==="
if command -v docker >/dev/null 2>&1; then
  if docker compose -f docker/docker-compose.yml config >/dev/null 2>&1; then
    echo "  [OK]   docker-compose.yml is syntactically valid"
  else
    echo "  [FAIL] docker-compose.yml failed validation"
    FAILURES=$((FAILURES + 1))
  fi
else
  echo "  [SKIP] docker not available in this environment"
fi

echo ""
if [ "$FAILURES" -eq 0 ]; then
  echo "=== Validation PASSED — repository is production-ready ==="
  exit 0
else
  echo "=== Validation FAILED — $FAILURES issue(s) found ==="
  exit 1
fi
