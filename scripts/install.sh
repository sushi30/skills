#!/bin/sh
set -eu
if [ -f "$0" ] && [ -d "$(dirname -- "$0")/../skills" ]; then
  root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
else
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT HUP INT TERM
  curl -fsSL https://github.com/sushi30/skills/archive/refs/heads/main.tar.gz -o "$tmp/skills.tar.gz"
  tar -xzf "$tmp/skills.tar.gz" -C "$tmp"
  root=$tmp/skills-main
fi
codex=0
opencode=0
claude=0
if [ "$#" -eq 0 ]; then codex=1; opencode=1; claude=1; fi
for arg in "$@"; do
  case "$arg" in
    --codex) codex=1 ;;
    --opencode) opencode=1 ;;
    --claude) claude=1 ;;
    *) echo "Usage: $0 [--codex] [--opencode] [--claude]" >&2; exit 2 ;;
  esac
done
codex_dir=${CODEX_SKILLS_DIR:-${CODEX_HOME:-$HOME/.codex}/skills}
opencode_dir=${OPENCODE_SKILLS_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills}
claude_dir=${CLAUDE_SKILLS_DIR:-${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills}
for target in codex opencode claude; do
  case "$target" in codex) [ "$codex" = 1 ] || continue; dir=$codex_dir ;; opencode) [ "$opencode" = 1 ] || continue; dir=$opencode_dir ;; claude) [ "$claude" = 1 ] || continue; dir=$claude_dir ;; esac
  mkdir -p "$dir"
  for skill in "$root"/skills/*; do
    name=${skill##*/}
    rm -rf "$dir/$name"
    cp -R "$skill" "$dir/"
  done
  echo "Installed skills in $dir"
done
