#!/usr/bin/env bash
# Run the backend with live reload.
set -euo pipefail
cd "$(dirname "$0")/../backend"

if [ ! -d node_modules ]; then
  echo "Installing backend dependencies..."
  npm install
fi

npm run dev
