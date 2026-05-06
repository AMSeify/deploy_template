# Deployment Notes

## Environment
1. Copy env:
   - `cp .env.sample .env`
2. Adjust secrets and ports.

## Build and Start
- `make build`
- `make start`

## Migration
- `make migrate`

## Backup Strategy
- Use `make backup` daily or before major release.
- Test restore periodically:
  - `make restore FILE=backups/<file>.sql`

## Reverse Proxy Routing
- `/` -> frontend
- `/api/*` -> backend
- `/admin/*` -> backend
