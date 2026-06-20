# Supervisor Configuration

This folder contains supervisor configuration files for the Podium Docker container.

## Files

### `supervisord.conf`
Main supervisor configuration that manages:
- **nginx** - Web server (daemon off mode for containers)
- **php-fpm** - PHP FastCGI Process Manager
- Supervisor control socket and RPC interface

### `laravel-worker.conf`
Laravel queue worker configuration:
- Runs `php artisan queue:work` for background job processing
- Configured for container environment (`/usr/share/nginx/html/`)
- Uses `www-data` user for proper permissions
- 4 worker processes by default
- Auto-restart on failure
- Logs to `storage/logs/worker.log`

## Container Integration

Both files are copied to `/etc/supervisor/conf.d/` in the Docker container and automatically loaded by supervisord.

## Customization

To modify Laravel queue workers:
- Edit `laravel-worker.conf`
- Adjust `numprocs` for more/fewer workers
- Change queue connection or other artisan options
- Rebuild Docker image to apply changes
