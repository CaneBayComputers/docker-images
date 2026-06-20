#!/bin/bash
if [ -n "$PYTHON_APP_COMMAND" ]; then
    cd /usr/share/nginx/html
    if [ -f ".env" ]; then
        set -a
        source .env
        set +a
    fi
    exec $PYTHON_APP_COMMAND
else
    exec sleep infinity
fi
