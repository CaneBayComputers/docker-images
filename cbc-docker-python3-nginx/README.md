# Python 3 + Nginx Docker Image

Custom Docker image for Python/FastAPI/Django development platform.

## Stack
- **Ubuntu Noble** (24.04 LTS)
- **Python 3** with packages (fastapi, uvicorn, django, gunicorn, sqlalchemy, etc.)
- **Nginx** web server (reverse proxy to uvicorn)
- **Supervisor** process manager

## Structure
```
├── nginx/             # Nginx site configuration
├── supervisor/        # Supervisor configurations
│   ├── supervisord.conf      # Main process manager
│   └── python-worker.conf    # Background worker (autostart=false)
```

## Build & Push
```bash
./build_push.sh
```

## Container Details
- **Web root**: `/usr/share/nginx/html/`
- **Port**: 80 (Nginx) → 8000 (uvicorn, internal)
- **Process manager**: Supervisor (nginx, uvicorn)
- **App entry point**: `/usr/share/nginx/html/main.py` (exposes `app`)

## Python Packages (pre-installed)
- `fastapi` — async web framework
- `uvicorn` — ASGI server
- `django` — full-stack web framework
- `gunicorn` — WSGI server
- `python-dotenv` — environment variable loading
- `sqlalchemy` — ORM / database toolkit
- `psycopg2-binary` — PostgreSQL adapter
- `PyMySQL` — MySQL/MariaDB adapter (pure Python)
- `pymongo` — MongoDB driver
- `redis` — Redis client
- `pymemcache` — Memcached client (pure Python, supports connection pooling)

## Background Worker
`python-worker.conf` is included but `autostart=false` — enable it per-project by setting `autostart=true` and providing `/usr/share/nginx/html/worker.py`.

## Upload Limit
- `client_max_body_size`: 128MB
