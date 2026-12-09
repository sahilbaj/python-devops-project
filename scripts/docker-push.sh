#!/bin/bash

set -euo pipefail

if [[ -z "${IMAGE_NAME:-}" ]]; then
    echo "ERROR: IMAGE_NAME is missing"
    exit 1
fi

if [[ -z "${GITHUB_SHA:-}" ]]; then
    echo "ERROR: GITHUB_SHA is missing"
    exit 1
fi

echo "Building production Docker image..."

docker build \
  --platform linux/amd64 \
  --label "org.opencontainers.image.source=https://github.com/${GITHUB_REPOSITORY}" \
  -t "${IMAGE_NAME}:${GITHUB_SHA}" \
  -t "${IMAGE_NAME}:latest" .

echo "Pushing versioned image..."

docker push "${IMAGE_NAME}:${GITHUB_SHA}"

echo "Pushing latest image..."

docker push "${IMAGE_NAME}:latest"

echo "Docker images published successfully!"