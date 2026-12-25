#!/usr/bin/env bash
# Run a task in the T3 Code app and wait for the reply.
set -euo pipefail

provider=${T3_PROVIDER:-antigravity}
model=${T3_MODEL:-gemini-4-carbon}

usage() {
  echo "usage: t3-task.sh start <project-dir> <prompt-file> [title]" >&2
  echo "       t3-task.sh send <thread-id> <prompt-file>" >&2
  echo "       t3-task.sh status <thread-id>" >&2
  exit 64
}

command -v t3 >/dev/null || { echo "t3 not found: open T3 Code once" >&2; exit 1; }

case "${1:-}" in
  start)
    [[ $# -ge 3 && $# -le 4 && -d $2 && -f $3 ]] || usage
    dir=$(cd "$2" && pwd)
    if ! t3 thread list --project "$dir" --json >/dev/null 2>&1; then
      t3 project add "$dir" >&2
    fi
    t3 thread start "$dir" - --provider "$provider" --model "$model" \
      --title "${4:-$(basename "$3")}" --wait <"$3"
    ;;
  send)
    [[ $# -eq 3 && -f $3 ]] || usage
    t3 thread send "$2" - --wait <"$3"
    ;;
  status)
    [[ $# -eq 2 ]] || usage
    t3 thread show "$2" --messages 3
    ;;
  *) usage ;;
esac
