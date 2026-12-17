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
mkdir -p "$tmp/archive/skills-main" "$tmp/bin"
cp -R "$root/skills" "$tmp/archive/skills-main/"
tar -czf "$tmp/skills.tar.gz" -C "$tmp/archive" skills-main
cat > "$tmp/bin/curl" <<'EOF'
#!/bin/sh
cp "$TEST_ARCHIVE" "$4"
EOF
chmod +x "$tmp/bin/curl"
export TEST_ARCHIVE="$tmp/skills.tar.gz" PATH="$tmp/bin:$PATH"
export CODEX_SKILLS_DIR="$tmp/piped-codex"
sh -s -- --codex < "$root/scripts/install.sh"
[ -f "$CODEX_SKILLS_DIR/handoff/SKILL.md" ]
printf 'installer checks passed\n'
