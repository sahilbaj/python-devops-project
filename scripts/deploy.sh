#!/bin/bash

set -euo pipefail

if [[ -z "${RENDER_DEPLOY_HOOK_URL:-}" ]]; then
    echo "Render deploy hook is not configured yet."
    echo "Skipping deployment."
    exit 0
fi

if [[ -z "${IMAGE_URL:-}" ]]; then
    echo "ERROR: Docker image URL is missing."
    exit 1
fi

echo "Deploying image: ${IMAGE_URL}"

curl --fail --silent --show-error \
    --get \
    --data-urlencode "imgURL=${IMAGE_URL}" \
    "${RENDER_DEPLOY_HOOK_URL}"

echo "Deployment request submitted successfully!"