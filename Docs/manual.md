# Manual

## Requirements
- Docker Engine + Docker Compose plugin
- GNU Make

## Quick Start
1. Copy env file:
   - `make env`
2. Build images:
   - `make build`
3. Start stack:
   - `make start`
4. Open app:
   - `http://localhost:8080` (or your `APP_PORT`)

## URL Routing (Single External Port)
- `/` -> frontend service
- `/api/*` -> backend service
- `/admin/*` -> backend service

All traffic enters through one gateway port (default `8080`) and gets routed by Nginx.

## Useful Commands
- `make logs` to follow logs
- `make migrate` to apply Alembic migrations
- `make backup` to create DB backup
- `make restore FILE=backups/<dump>.sql` to restore DB
- `make stop` to stop all services
