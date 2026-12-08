#!/usr/bin/env bash
set -euo pipefail

cd /home/ubuntu/aws-wordpress-devops-modernization

STATE="$HOME/.wordpress-deployed-sha"

exec 9>"$HOME/.wordpress-deploy.lock"
flock -n 9 || exit 0

git fetch --quiet origin main
SHA=$(git rev-parse origin/main)

if [[ -f "$STATE" ]] && [[ "$(cat "$STATE")" == "$SHA" ]]; then
    exit 0
fi

STATUS=$(gh run list --workflow ci.yml \
    --branch main --event push --commit "$SHA" \
    --limit 1 --json conclusion \
    --jq '.[0].conclusion // ""')

if [[ "$STATUS" != "success" ]]; then
    exit 0
fi

test -z "$(git status --porcelain)"
git merge --ff-only "$SHA"
test "$(git rev-parse HEAD)" = "$SHA"

sudo -n ./scripts/deploy.sh

echo "$SHA" > "$STATE"
echo "Deployment successful: $SHA"
