# AGENTS.md
{{PROJECT_NAME}}: {{one-line purpose}}. Multi-service repo, any language per service.

## Commands (repo root)
- `make test` / `make lint` / `make build` / `make gen`: all services
- `make test SVC=api`: one service (works for every target)
- `make up` / `make down`: local stack (`deploy/compose.yaml`)

## Layout
- `services/api|ui|client|worker`: one deployable each. Add more by copying a folder
- `contracts/openapi.yaml`: source of truth for the API
- `docs/architecture.md`: components and data flow. Record big decisions in `docs/decisions/NNNN-title.md`
- `deploy/`: compose and deployment files

## Service contract
Each `services/<name>/` has a `Makefile` with targets `setup lint test build run gen`
(wrapping the native tools) and an `AGENTS.md` with stack-specific rules. Nothing else is required.

## Rules
- Contract first: edit `contracts/`, then `make gen`. Never hand-edit `generated/` dirs.
- Services talk only via the contract. Never import another service's code.
- Config via env vars, listed in `.env.example`. No secrets in git.
- Logs: JSON to stdout. Errors: add context, never swallow.
- Pin dependencies, commit lockfiles. Conventional Commits, small PRs.

## Ask first
New dependency, breaking contract change, auth/security change, new service.

## Done means
`make lint test build` pass for touched services; contract and docs updated.
