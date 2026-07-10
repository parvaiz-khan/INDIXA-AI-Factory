# Contributing

## Branching model
- `main` — always deployable; protected, requires passing CI + review
- `develop` — integration branch for in-progress work
- `feature/<short-description>` — one branch per feature/fix, branched from `develop`

## Pull requests
1. Branch from `develop`.
2. Make your change, following `docs/DEVELOPMENT_GUIDE.md` code style rules.
3. Ensure `pnpm run lint`, `pnpm run test`, and `bash scripts/verify.sh` all pass locally.
4. Open a PR against `develop` with a clear description of what changed and why.
5. CI (`.github/workflows/ci.yml`) must pass: lint, tests, docker build validation,
   security scan.
6. At least one review from the relevant CODEOWNER (`.github/CODEOWNERS`) is required.
7. Squash-merge once approved.

## Commit messages
Use Conventional Commits style: `type(scope): summary`
Types: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `ci`, `perf`, `security`.

Example: `feat(backend): add refresh token rotation endpoint`

## Changes to AI Factory configuration
Changes under `ai-factory/rules/`, `ai-factory/agents/*/role.yaml`, or
`ai-factory/agents/*/system_prompt.md` require sign-off from a tech lead (see
`.github/CODEOWNERS`) since they affect agent authority and behavior directly.

## Reporting issues
Use the repository issue tracker. For security issues, follow `docs/SECURITY.md` instead
of filing a public issue.

## Code of conduct
Be direct, be kind, assume good faith. Disagreements about technical approach are
expected and welcome — resolve them with evidence (benchmarks, tests, prior art) where
possible.
