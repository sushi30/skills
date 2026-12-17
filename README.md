# Workflow skills

Five portable agent skills for handing off work, preparing a PR, catching up on a thread, reviewing recent sessions, and reporting to a parent. Each skill lives in `skills/<name>/SKILL.md`.

Install the evaluation dependencies with `npm install --no-save promptfoo "@openai/codex-sdk@>=0.156.1 <0.173.0"`, then run `npx promptfoo eval -c evals/promptfooconfig.yaml --no-cache`. The Codex SDK provider needs a working Codex installation and authentication; the rubric grader also requires a configured model provider. The tests ask the agent to describe its next actions in a simulated scenario; they do not create real threads or PRs.

## Quick start

```sh
git clone https://github.com/sushi30/skills.git
cd skills
./scripts/install.sh                 # Codex and OpenCode
# Or: ./scripts/install.sh --codex
# Or: ./scripts/install.sh --opencode
```

Restart your agent to discover the skills. Codex installs to `${CODEX_HOME:-$HOME/.codex}/skills`; OpenCode installs to `${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills`. Set `CODEX_SKILLS_DIR` or `OPENCODE_SKILLS_DIR` to override either destination. The installer refuses to overwrite an existing skill.
