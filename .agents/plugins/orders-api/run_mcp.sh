#!/bin/sh
set -eu

REPO_ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
PYTHON="$REPO_ROOT/.venv/bin/python"

if [ ! -x "$PYTHON" ]; then
    echo "orders MCP server requires $PYTHON (run 'make setup' first)." >&2
    exit 1
fi

exec "$PYTHON" "$REPO_ROOT/mcp_server/orders_mcp.py"
