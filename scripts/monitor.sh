#!/usr/bin/env bash
set -euo pipefail

echo "=== Server Monitoring ==="
date
echo "=== Memory ==="
free -h
echo "=== Disk Usage ==="
df -h /
echo "=== Container Status ==="
docker ps
echo "=== Resource Usage ==="
docker stats --no-stream
echo "=== Application Health ==="

if curl -fsS --max-time 10 -o /dev/null http://localhost/wp-login.php; then
    echo "OK: WordPress is healthy"
else
    echo "ALERT: WordPress is unavailable" >&2
    exit 1
fi
