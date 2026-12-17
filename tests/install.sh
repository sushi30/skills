#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export CODEX_SKILLS_DIR="$tmp/codex" OPENCODE_SKILLS_DIR="$tmp/opencode"
"$root/scripts/install.sh" --codex
[ -f "$CODEX_SKILLS_DIR/handoff/SKILL.md" ]
[ ! -e "$OPENCODE_SKILLS_DIR" ]
"$root/scripts/install.sh" --opencode
[ -f "$OPENCODE_SKILLS_DIR/report/SKILL.md" ]
if "$root/scripts/install.sh" --codex >/dev/null 2>&1; then echo 'overwrite accepted' >&2; exit 1; fi
printf 'installer checks passed\n'
