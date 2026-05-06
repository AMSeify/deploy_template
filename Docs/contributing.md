# Contributing Guide

## Branching
- Use feature branches: `feature/<name>`
- Keep PRs focused and small.

## Commit Style
Use clear commit messages, for example:
- `feat(api): add user list endpoint`
- `fix(worker): handle timeout retry`
- `docs: update deployment notes`

## Local Validation
Before opening PR:
1. `make build`
2. `make start`
3. Verify `/`, `/api/health`, `/admin/health`
4. `make stop`

## Migrations
If models change:
- `make makemigration MSG="describe change"`
- `make migrate`
