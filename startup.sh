#!/bin/bash

# Terminate background processes when the script exits
trap 'kill -TERM $PID_VNC $PID_NOVNC; wait; exit' TERM INT


echo "------------------------------------------------------------"
echo "Starting Playwright MCP application with full options..."
echo "------------------------------------------------------------"

# Start Playwright MCP with full options
exec node /app/cli.js \
    --config /config/config.json \
    --viewport-size "${PLAYWRIGHT_VIEWPORT_SIZE}" \
    --no-sandbox
