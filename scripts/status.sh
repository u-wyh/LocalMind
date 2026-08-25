#!/bin/bash

echo "=== Ollama ==="

systemctl status ollama --no-pager


echo

echo "=== Docker ==="

docker ps
