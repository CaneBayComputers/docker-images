#!/bin/bash
if [ -n "$NODE_APP_COMMAND" ]; then
    cd /usr/share/nginx/html
    if [ -f ".env" ]; then
        set -a
        source .env
        set +a
    fi
    exec $NODE_APP_COMMAND
else
    exec sleep infinity
fi
