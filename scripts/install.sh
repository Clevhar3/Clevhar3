#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
AGENTS_SRC="$REPO_ROOT/agents"

usage() {
  echo "Usage: $0 --tool <tool-name>"
  echo ""
  echo "Tools:"
  echo "  claude-code    Copy agents to ~/.claude/agents/"
  exit 1
}

TOOL=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --tool)
      TOOL="$2"
      shift 2
      ;;
    -h|--help)
      usage
      ;;
    *)
      echo "Unknown argument: $1"
      usage
      ;;
  esac
done

if [[ -z "$TOOL" ]]; then
  echo "Error: --tool is required."
  usage
fi

case "$TOOL" in
  claude-code)
    DEST_DIR="$HOME/.claude/agents"
    echo "Installing agents to $DEST_DIR ..."
    mkdir -p "$DEST_DIR"

    count=0
    for agent_file in "$AGENTS_SRC"/*.md; do
      if [[ -f "$agent_file" ]]; then
        filename="$(basename "$agent_file")"
        cp "$agent_file" "$DEST_DIR/$filename"
        echo "  Installed: $filename"
        count=$((count + 1))
      fi
    done

    echo ""
    echo "Done. $count agent(s) installed to $DEST_DIR"
    ;;
  *)
    echo "Error: Unknown tool '$TOOL'."
    usage
    ;;
esac
