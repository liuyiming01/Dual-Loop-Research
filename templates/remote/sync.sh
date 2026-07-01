#!/usr/bin/env bash
set -euo pipefail

# Dual-Loop Research remote sync template.
# Edit PROJECT, REMOTE, REMOTE_ROOT, and MANIFEST before use.

PROJECT="${PROJECT:-project-name}"
REMOTE="${REMOTE:-submit-host}"
REMOTE_ROOT="${REMOTE_ROOT:-/remote/path/to/project}"

MANIFEST=(
  "AGENTS.md"
  "PROJECT_CONTRACT.md"
  "RESEARCH_BRIEF.md"
  "SNAPSHOT.md"
  "EXPERIMENT_QUEUE.md"
  "REMOTE_EXECUTION.md"
  "ARTIFACT_INDEX.md"
  "docs/research_versions/"
  "src/"
  "scripts/"
  "configs/"
  "slurm/"
)

usage() {
  echo "Usage:"
  echo "  ./sync.sh check"
  echo "  ./sync.sh deploy"
  echo "  ./sync.sh deploy <local_path>"
  echo "  ./sync.sh pull <remote_relpath> [local_path]"
}

ensure_remote_root() {
  ssh "$REMOTE" "mkdir -p '$REMOTE_ROOT'"
}

deploy_one() {
  local path="$1"
  rsync -avz --relative "$path" "$REMOTE:$REMOTE_ROOT/"
}

cmd="${1:-}"

case "$cmd" in
  check)
    echo "Project: $PROJECT"
    echo "Remote: $REMOTE"
    echo "Remote root: $REMOTE_ROOT"
    echo "Managed files:"
    printf '  %s\n' "${MANIFEST[@]}"
    ;;

  deploy)
    ensure_remote_root
    if [[ $# -ge 2 ]]; then
      deploy_one "$2"
    else
      for path in "${MANIFEST[@]}"; do
        if [[ -e "$path" ]]; then
          deploy_one "$path"
        fi
      done
    fi
    ;;

  pull)
    if [[ $# -lt 2 ]]; then
      usage
      exit 1
    fi
    remote_rel="$2"
    local_path="${3:-$remote_rel}"
    mkdir -p "$(dirname "$local_path")"
    rsync -avz "$REMOTE:$REMOTE_ROOT/$remote_rel" "$local_path"
    ;;

  *)
    usage
    exit 1
    ;;
esac
