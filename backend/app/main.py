from fastapi import FastAPI
from sqlalchemy import text

from .db import SessionLocal

app = FastAPI(title="Deploy Template API", version="0.1.0")


@app.get("/api/health")
def api_health() -> dict:
    return {"status": "ok", "service": "backend", "scope": "api"}


@app.get("/admin/health")
def admin_health() -> dict:
    return {"status": "ok", "service": "backend", "scope": "admin"}


@app.get("/api/db-check")
def db_check() -> dict:
    with SessionLocal() as session:
        session.execute(text("SELECT 1"))
    return {"status": "ok", "database": "reachable"}
