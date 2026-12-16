#!/usr/bin/env bash
set -euo pipefail

FORCE=false
if [[ "${1:-}" == "--force" ]]; then
  FORCE=true
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_ROOT="$REPO_ROOT/skills"
TARGET_ROOT="$HOME/.copilot/skills"

mkdir -p "$TARGET_ROOT"

for skill_dir in "$SOURCE_ROOT"/*/; do
  [[ -d "$skill_dir" ]] || continue
  name="$(basename "$skill_dir")"
  link_path="$TARGET_ROOT/$name"

  if [[ -L "$link_path" ]]; then
    rm "$link_path"
  elif [[ -e "$link_path" ]]; then
    if [[ "$FORCE" == "true" ]]; then
      rm -rf "$link_path"
    else
      echo "Skipping '$name': '$link_path' already exists as a regular directory. Re-run with --force to replace it." >&2
      continue
    fi
  fi

  ln -s "$skill_dir" "$link_path"
  echo "Linked $name -> $skill_dir"
done
