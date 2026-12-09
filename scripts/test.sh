
#!/bin/bash

set -e

echo "Executing unit tests..."

python -m pytest -v

echo "All tests passed!"
