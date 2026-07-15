#!/usr/bin/env sh
set -eu

usage() {
  cat <<'EOF'
Usage:
  ./install.sh --user
  ./install.sh --project /path/to/project

Existing agent files are never overwritten.
EOF
}

case "${1:-}" in
  --user)
    [ "$#" -eq 1 ] || { usage >&2; exit 2; }
    destination="${HOME}/.claude/agents"
    ;;
  --project)
    [ "$#" -eq 2 ] || { usage >&2; exit 2; }
    destination="${2%/}/.claude/agents"
    ;;
  *)
    usage >&2
    exit 2
    ;;
esac

source_file="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)/.claude/agents/business-hit-analysis-skill-refiner.md"
target_file="$destination/business-hit-analysis-skill-refiner.md"

if [ -e "$target_file" ]; then
  printf 'Refusing to overwrite existing file: %s\n' "$target_file" >&2
  exit 1
fi

mkdir -p "$destination"
cp "$source_file" "$target_file"
printf 'Installed: %s\n' "$target_file"
