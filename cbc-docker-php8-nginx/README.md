# PHP 8.3 + Nginx Docker Image

Custom Docker image for Podium PHP development platform.

## Stack
- **Ubuntu Noble** (24.04 LTS)
- **PHP 8.3** with extensions (bcmath, gd, mysql, redis, etc.)
- **Nginx** web server
- **Supervisor** process manager
- **Composer** dependency manager
- **WP-CLI** for WordPress projects

## Database drivers

PDO drivers for MySQL, PostgreSQL and **SQLite** are all compiled in, plus redis
and mongodb. Podium projects can pick any of them with `--database` without
touching the image — a driver missing here means `could not find driver` at
migration time.

## Structure
```
├── composer/           # Composer installer script
├── nginx/             # Nginx site configuration
├── supervisor/        # Supervisor configurations
│   ├── supervisord.conf      # Main process manager
│   └── laravel-worker.conf   # Laravel queue workers
└── wp/                # WordPress CLI binary
```

## Build & Push
```bash
./build_push.sh
```

## Container Details
- **Web root**: `/usr/share/nginx/html/`
- **User**: `www-data` for web processes
- **Port**: 80
- **Process manager**: Supervisor (nginx, php-fpm, laravel-workers)

## Laravel Features
- Queue workers (4 processes)
- Auto-restart on failure
- Logging to `storage/logs/worker.log`

## PHP Configuration
- Upload limit: 128MB
- Post limit: 128MB
- Display errors: On (development)
