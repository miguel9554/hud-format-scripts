#!/bin/sh

set -e

USAGE="Usage: $0 <repo_name>"

repo_name=${1:?$USAGE}

mkdir ${repo_name}
cd ${repo_name}

# Create HUD-required structure
mkdir -p sources      # ✅ Verilog files go here (NOT rtl/)
mkdir -p tests        # ✅ Test files go here (NOT harness/)
mkdir -p docs         # Optional: specifications

# Create pyproject.toml
cat > pyproject.toml << EOF
[project]
name = "${repo_name}"
version = "0.1.0"
requires-python = ">=3.10"
dependencies = [
    "cocotb>=1.8.0",
    "pytest>=7.0.0",
    "pytest-xdist>=3.0.0",
]
EOF

# Create README
cat > README.md << 'EOF'
# Verilog Problems
Local repository for HUD verilog evaluation problems.
EOF

# Initial commit
git init
git add .
git commit -m "Initial commit"
