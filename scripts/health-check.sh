#!/bin/bash

set -e

URL="${1:-http://127.0.0.1:8080/health}"

echo "Checking application health..."

RESPONSE=$(curl -fsS "$URL")

STATUS=$(echo "$RESPONSE" | jq -r '.status')

if [[ "$STATUS" == "UP" ]]; then
    echo "Application is healthy!"
else
    echo "Application health check failed!"
    exit 1
fi