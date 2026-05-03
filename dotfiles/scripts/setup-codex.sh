#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_dir="$repo_root/.config/codex"
target_dir="${HOME}/.codex"

link_path() {
  local src="$1"
  local dst="$2"

  mkdir -p "$(dirname "$dst")"

  if [[ -L "$dst" ]]; then
    local current_target
    current_target="$(readlink "$dst")"
    if [[ "$current_target" == "$src" ]]; then
      return
    fi
    echo "Skipping existing symlink with different target: $dst"
    return
  fi

  if [[ -e "$dst" ]]; then
    echo "Skipping existing path: $dst"
    return
  fi

  ln -s "$src" "$dst"
}

mkdir -p "$target_dir"

link_path "$source_dir/config.toml" "$target_dir/config.toml"
link_path "$source_dir/README.md" "$target_dir/README.md"
link_path "$source_dir/rules" "$target_dir/rules"
link_path "$source_dir/skills/karpathy-guidelines" "$target_dir/skills/karpathy-guidelines"

echo "Codex dotfiles linked into $target_dir"
echo "Auth, history, caches, logs, and SQLite state were left untouched."
