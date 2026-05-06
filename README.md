# Fullstack Python Deploy Template (GitLab Ready)

A production-style starter template with:
- Frontend + Backend + Worker + PostgreSQL
- Nginx gateway with single-port routing
- Alembic migration setup
- Docker Compose orchestration
- Makefile operations for lifecycle and backup/restore

## Project Structure

```text
.
├── alembic/
│   └── versions/
├── Docs/
│   ├── api.md
│   ├── architecture.md
│   ├── contributing.md
│   ├── deployment.md
│   └── manual.md
├── workers/
│   ├── Dockerfile
│   ├── requirements.txt
│   └── worker.py
├── backend/
│   ├── app/
│   ├── Dockerfile
│   └── requirements.txt
├── frontend/
│   ├── html/
│   ├── nginx.conf
│   └── Dockerfile
├── Dockerfile
├── nginx.gateway.conf
├── docker-compose.yml
├── alembic.ini
├── Makefile
├── .dockerignore
└── .env.example
```

## Environment Templates
- `.env.example`
- `.env.sample`

Copy one of them to `.env` and adjust values:

```bash
cp .env.sample .env
```

## Routing Through One Port
All incoming traffic uses a single external port (`APP_PORT`, default `8080`) at the gateway:
- `/` -> frontend
- `/api` -> backend
- `/admin` -> backend

## Start
1. `make env`
2. `make build`
3. `make start`
4. Open `http://localhost:8080`

## Makefile Targets
- `make build`
- `make start`
- `make stop`
- `make restart`
- `make logs`
- `make migrate`
- `make makemigration MSG="your message"`
- `make backup`
- `make restore FILE=backups/db_YYYYMMDD_HHMMSS.sql`
- `make clean`

## GitLab Template Notes
This structure is suitable for pushing as a GitLab starter template repository.
You can add CI/CD by creating `.gitlab-ci.yml` for:
- lint/test stages
- Docker image build & push
- deployment stages per environment
