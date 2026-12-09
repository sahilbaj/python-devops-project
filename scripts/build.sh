#!/bin/bash

set -e

echo "Starting Python build..."

python -m compileall -q app

echo "Python compilation successful!"