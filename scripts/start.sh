#!/bin/bash
set -e

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

echo "Starting LocalMind..."

sudo systemctl start ollama

docker compose up -d

echo "LocalMind started."
echo "Open WebUI: http://localhost:3000"
