#!/bin/bash

# Terminate background processes when the script exits
trap 'kill -TERM $PID_VNC $PID_NOVNC; wait; exit' TERM INT

# Start vncserver
vncserver ${DISPLAY} \
  -fg \
  -localhost no \
  -SecurityTypes None \
  -I-KNOW-THIS-IS-INSECURE \
  -geometry ${VNC_RESOLUTION} \
  -xstartup /usr/local/bin/xstartup &
PID_VNC=$!

# Wait for VNC server to open TCP port
echo "Waiting for VNC server to start on port ${VNC_PORT}..."
timeout=15
start_time=$(date +%s)
while ! nc -z localhost ${VNC_PORT}; do
    current_time=$(date +%s)
    elapsed_time=$((current_time - start_time))
    if [ ${elapsed_time} -ge ${timeout} ]; then
        echo "Timeout: VNC server did not start within ${timeout} seconds."
        exit 1
    fi
    sleep 0.2
done
echo "VNC server started successfully."

# Start noVNC (websockify)
websockify --web /usr/local/novnc/ ${NOVNC_PORT} localhost:${VNC_PORT} &
PID_NOVNC=$!

echo "----------------------------------------------------"
echo "  VNC/noVNC server started (Passwordless)."
echo "  Connect to:"
echo "    - Web Browser (noVNC): http://localhost:${NOVNC_PORT}/"
echo "----------------------------------------------------"
echo "Starting Playwright MCP application with full options..."

# Start Playwright MCP with full options
exec node /app/cli.js \
    --config /config/config.json \
    --no-sandbox

# Wait for main process vncserver to exit
wait $PID_VNC
