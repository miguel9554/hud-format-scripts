#!/bin/bash
set -e

MODULE_NAME="$(basename "$PWD")"

git checkout -b "$MODULE_NAME"

# Add your Verilog source files
cat > "sources/${MODULE_NAME}.sv" << EOF
// TODO this shouldn't be here.
\`timescale 1ps/1ps
module ${MODULE_NAME} (
    input wire clk
);
endmodule
EOF

# Add .gitignore
cat > .gitignore << 'EOF'
*.pytest_cache
*.egg-info**
.venv
sim_build/*
**/__pycache__/**
EOF
