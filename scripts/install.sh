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
if [ "$#" -eq 0 ]; then codex=1; opencode=1; fi
for arg in "$@"; do
  case "$arg" in
    --codex) codex=1 ;;
    --opencode) opencode=1 ;;
    *) echo "Usage: $0 [--codex] [--opencode]" >&2; exit 2 ;;
  esac
done
codex_dir=${CODEX_SKILLS_DIR:-${CODEX_HOME:-$HOME/.codex}/skills}
opencode_dir=${OPENCODE_SKILLS_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills}
for target in codex opencode; do
  case "$target" in codex) [ "$codex" = 1 ] || continue; dir=$codex_dir ;; opencode) [ "$opencode" = 1 ] || continue; dir=$opencode_dir ;; esac
  for skill in "$root"/skills/*; do
    name=${skill##*/}
    if [ -e "$dir/$name" ] || [ -L "$dir/$name" ]; then
      echo "Refusing to overwrite existing skill: $dir/$name" >&2; exit 1
    fi
  done
done
for target in codex opencode; do
  case "$target" in codex) [ "$codex" = 1 ] || continue; dir=$codex_dir ;; opencode) [ "$opencode" = 1 ] || continue; dir=$opencode_dir ;; esac
  mkdir -p "$dir"
  for skill in "$root"/skills/*; do cp -R "$skill" "$dir/"; done
  echo "Installed skills in $dir"
done
