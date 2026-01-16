#!/bin/sh
set -e

USAGE="Usage: $0 <repo_name>"

repo_name=${1:?$USAGE}

# Check: valid simple Verilog identifier
# Regex: ^[_a-zA-Z][_a-zA-Z0-9]*$
if ! echo "$repo_name" | grep -Eq '^[_a-zA-Z][_a-zA-Z0-9]*$'; then
    echo "Error: '$repo_name' is not a valid Verilog identifier."
    echo "Allowed: letters, digits, underscore; must not start with a digit."
    exit 1
fi

./scripts/create_empty_dir.sh "$repo_name"
cd "$repo_name"
../scripts/create_files.sh
../scripts/create_tests.sh
../scripts/create_docs.sh
git add .
git commit -m "Placeholder files"

# Install packages
uv sync

# Show files
tree

# Run test
uv run pytest tests/test_${repo_name}_hidden.py -v
