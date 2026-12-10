#!/bin/bash

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." || exit 1

echo "=== Ollama ==="
ollama_status=0
systemctl status ollama --no-pager || ollama_status=$?

echo
echo "=== Open WebUI ==="
docker compose ps || exit $?
exit "$ollama_status"
