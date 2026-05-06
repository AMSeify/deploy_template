# API Sample

## Base URL
All endpoints are behind the gateway:
- `http://localhost:8080`

## Health Endpoints
- `GET /api/health`
- `GET /admin/health`
- `GET /api/db-check`

## Example
```bash
curl http://localhost:8080/api/health
```

Expected response:
```json
{
  "status": "ok",
  "service": "backend",
  "scope": "api"
}
```
