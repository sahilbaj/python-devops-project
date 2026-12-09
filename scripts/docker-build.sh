#!/bin/bash

set -e

IMAGE_NAME="python-employee-service"

echo "Building Docker image..."

docker build \
  -t ${IMAGE_NAME}:latest .

echo "Docker image built successfully!"