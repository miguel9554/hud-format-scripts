#!/bin/bash
set -e

MODULE_NAME="$(basename "$PWD")"

cat > docs/Specification.md << EOF
# ${MODULE_NAME} Specification

## Interface
- \`clk\`: Clock input (rising edge triggered)

## Behavior
TODO
EOF

cat > prompt.txt << EOF
Implement TODO in sources/${MODULE_NAME}.sv.
See docs/Specification.md for details.
EOF
