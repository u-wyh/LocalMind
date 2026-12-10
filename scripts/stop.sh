#!/bin/bash
set -e

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

echo "Stopping LocalMind..."

docker compose down

echo "LocalMind stopped."
