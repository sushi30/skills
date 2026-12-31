#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export CODEX_SKILLS_DIR="$tmp/codex" OPENCODE_SKILLS_DIR="$tmp/opencode" CLAUDE_SKILLS_DIR="$tmp/claude"
"$root/scripts/install.sh" --codex
[ -f "$CODEX_SKILLS_DIR/handoff/SKILL.md" ]
[ ! -e "$OPENCODE_SKILLS_DIR" ]
[ ! -e "$CLAUDE_SKILLS_DIR" ]
"$root/scripts/install.sh" --opencode
[ -f "$OPENCODE_SKILLS_DIR/report/SKILL.md" ]
"$root/scripts/install.sh" --claude
[ -f "$CLAUDE_SKILLS_DIR/report/SKILL.md" ]
touch "$CODEX_SKILLS_DIR/handoff/stale"
"$root/scripts/install.sh" --codex
[ -f "$CODEX_SKILLS_DIR/handoff/SKILL.md" ]
[ ! -e "$CODEX_SKILLS_DIR/handoff/stale" ]
ln -s "$root/skills/report" "$tmp/linked"
rm -rf "$CODEX_SKILLS_DIR/report"
ln -s "$tmp/linked" "$CODEX_SKILLS_DIR/report"
"$root/scripts/install.sh" --codex
[ -f "$CODEX_SKILLS_DIR/report/SKILL.md" ]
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
