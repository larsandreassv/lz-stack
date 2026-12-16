#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
TARGET="$HOME/.copilot/skills"
mkdir -p "$TARGET"

for dir in "$ROOT"/skills/*/; do
  name="$(basename "$dir")"
  link="$TARGET/$name"
  if [[ -L "$link" ]]; then rm "$link"
  elif [[ -e "$link" ]]; then echo "Skipping $name: $link already exists" >&2; continue
  fi
  ln -s "$dir" "$link"
  echo "Linked $name"
done
