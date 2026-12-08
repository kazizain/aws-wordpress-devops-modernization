#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

export IMAGE_TAG="${1:-$(git rev-parse --short HEAD)}"
IMAGE="wordpress-modernized:${IMAGE_TAG}"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  if [[ -n "${1:-}" ]]; then
    echo "Image not found: $IMAGE" >&2
    exit 1
  fi
  docker compose build
fi

docker compose up -d --no-build

for _ in {1..30}; do
  if curl -fsS --max-time 5 -o /dev/null http://localhost/wp-login.php; then
    echo "Healthy: $IMAGE"
    exit 0
  fi
  sleep 2
done

echo "Health check failed: $IMAGE" >&2
exit 1
