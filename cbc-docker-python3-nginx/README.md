# Python 3 + Nginx Docker Image

Custom Docker image for Python development on Podium — FastAPI, Flask, Django, and plain Python.

## Stack
- **Ubuntu Noble** (24.04 LTS)
- **Python 3** with packages (fastapi, uvicorn, django, flask, gunicorn, sqlalchemy, etc.)

  These are installed system-wide **on purpose**: Podium recreates project
  containers from this image on every `podium up`, so anything pip installed
  into a running container is lost. A framework missing from this list comes
  back as a 502 after a restart. Add new frameworks here, not at runtime.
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
