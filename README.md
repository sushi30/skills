# Workflow skills

Nine portable agent skills for claiming and unclaiming tickets, handing off work, fanning it out in parallel, preparing a PR, catching up on a thread, reviewing recent sessions, and reporting to a parent. Each skill lives in `skills/<name>/SKILL.md`.

Install the evaluation dependencies with `npm ci`, then run `npx promptfoo eval -c evals/promptfooconfig.yaml --no-cache`. The Codex SDK provider needs a working Codex installation and authentication; the rubric grader also requires a configured model provider. The tests ask the agent to describe its next actions in a simulated scenario; they do not create real threads or PRs.

## Quick start

```sh
curl -fsSL https://raw.githubusercontent.com/sushi30/skills/main/scripts/install.sh | sh                 # Codex, OpenCode and Claude Code
# Or: curl -fsSL https://raw.githubusercontent.com/sushi30/skills/main/scripts/install.sh | sh -s -- --codex
# Or: curl -fsSL https://raw.githubusercontent.com/sushi30/skills/main/scripts/install.sh | sh -s -- --opencode
# Or: curl -fsSL https://raw.githubusercontent.com/sushi30/skills/main/scripts/install.sh | sh -s -- --claude
```

Restart your agent to discover the skills. Codex installs to `${CODEX_HOME:-$HOME/.codex}/skills`; OpenCode installs to `${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills`; Claude Code installs to `${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills`. Set `CODEX_SKILLS_DIR`, `OPENCODE_SKILLS_DIR` or `CLAUDE_SKILLS_DIR` to override a destination. Re-running the installer replaces existing copies of its skills.
