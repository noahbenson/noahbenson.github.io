#!/usr/bin/env bash
# Serve the site locally with Docker at http://localhost:4000.
set -euo pipefail

cd "$(dirname "$0")"

if [ ! -d ./_posts ] || [ ! -r ./_config.yml ]; then
  echo "run.sh must be run from the site root" >&2
  exit 1
fi

exec docker compose up --build --remove-orphans
