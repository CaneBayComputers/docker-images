# Node.js + Nginx Docker Image

Custom Docker image for Node.js/Express/NestJS/Fastify development platform.

## Stack
- **Ubuntu Noble** (24.04 LTS)
- **Node.js 22 LTS** with npm, npx, and corepack
- **build-essential + python3** for native module compilation
- **Nginx** web server (reverse proxy to port 3000)
- **Supervisor** process manager

## Structure
```
├── nginx/             # Nginx site configuration
├── supervisor/        # Supervisor configuration
│   └── supervisord.conf      # Main process manager (nginx + node-app)
├── scripts/
│   └── start-node-app.sh     # Node app launcher (reads NODE_APP_COMMAND)
```

## Build & Push
```bash
./build_push.sh
```

## Container Details
- **Web root**: `/usr/share/nginx/html/`
- **Port**: 80 (Nginx) → 3000 (Node app, internal)
- **Process manager**: Supervisor (nginx, node-app)
- **Start hook**: Set `NODE_APP_COMMAND` environment variable

## NODE_APP_COMMAND

The container runs whatever command is set in `NODE_APP_COMMAND`. If unset, the node slot sleeps indefinitely (nginx still runs).

| Framework | NODE_APP_COMMAND |
|-----------|-----------------|
| Express   | `node server.js` |
| Fastify   | `node server.js` |
| NestJS    | `npm run start` |
| Plain Node | `node server.js` |

## Docker Compose Example

```yaml
services:
  server:
    image: canebaycomputers/cbc:nginx-node
    container_name: my-project
    environment:
      - "NODE_APP_COMMAND=node server.js"
    ports:
      - "8080:80"
    volumes:
      - .:/usr/share/nginx/html
      - /etc/hosts:/etc/hosts:ro
```

## Framework Pattern

The image ships Node/npm but **no framework packages**. Projects install their own deps via `package.json`, the same way PHP projects use Composer:

```
npm is in the Node image
Express/NestJS/Fastify is in package.json/node_modules
```

Run `npm install` inside the container after mounting your project.

## Upload Limit
- `client_max_body_size`: 128MB

## WebSocket Support
The Nginx config includes `Upgrade` and `Connection` proxy headers for WebSocket support out of the box.
