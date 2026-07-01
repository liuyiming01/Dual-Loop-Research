#!/usr/bin/env bash
set -euo pipefail

# Dual-Loop Research remote status template.
# Edit REMOTE, REMOTE_ROOT, and USER_NAME before use.

REMOTE="${REMOTE:-submit-host}"
REMOTE_ROOT="${REMOTE_ROOT:-/remote/path/to/project}"
USER_NAME="${USER_NAME:-$USER}"
LINES="${1:-80}"

echo "== Queue =="
ssh "$REMOTE" "squeue -u '$USER_NAME' || true"

echo
echo "== Recent logs =="
ssh "$REMOTE" "cd '$REMOTE_ROOT' 2>/dev/null && find outputs/logs -type f 2>/dev/null | sort | tail -n 5 | xargs -r -I{} sh -c 'echo ---- {}; tail -n $LINES {}' || true"

