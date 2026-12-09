#!/bin/bash

set -e

echo "Executing unit tests..."

pytest -v

echo "All tests passed!"