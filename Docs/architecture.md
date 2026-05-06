# Architecture

## Components
- Gateway (`nginx`) exposed to host on one port (`APP_PORT`, default 8080)
- Frontend (`nginx`) serving static site
- Backend (`FastAPI + SQLAlchemy + Alembic`)
- Worker (`Python loop` that can run background tasks)
- Database (`PostgreSQL`)

## Traffic Flow
1. Client sends request to `http://host:APP_PORT/...`
2. Gateway Nginx routes:
   - `/api/*` and `/admin/*` to backend
   - everything else to frontend

## Data Layer
- PostgreSQL stores application data
- Alembic manages schema migration

## Runtime Network
- All containers share bridge network `appnet`
- Internal DNS names: `frontend`, `backend`, `db`, `worker`

## Template Extension Points
- Add auth middleware on backend routes
- Split admin panel into separate frontend app behind `/admin`
- Replace sample worker loop with Celery/RQ/Arq jobs
