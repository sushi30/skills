---
name: catch-up
description: Reconstruct an existing thread's context, compare it with current repository and PR state, and determine whether work remains useful. Trigger on catch up, resume, sync when the request matches this workflow.
---
# Catch up

## 1. Reconstruct the thread

Read the thread, linked PRs and issues, user decisions, latest handoff, and unfinished work. Identify the original goal, accepted scope, current owner and next expected action. Distinguish user changes from agent changes and record uncertainties.

## 2. Compare with current state

Inspect `git status --short --branch` and `git log -5 --oneline`. Discover the target default branch and fetch it, for example `git fetch origin main` if it is `main`. Compare the branch and base with `git log --oneline --left-right origin/main...HEAD` and inspect relevant files or diffs. Read live PR/issue, CI and review status where available. Check whether the original problem still exists and whether another change supersedes it; a clean textual merge alone is not enough. Preserve uncommitted changes.

## 3. Decide and act

- **Still needed or uncertain:** leave the thread active. Summarize the goal, current implementation and review state, what changed on the base, remaining work, and one recommended next step. Do not start implementation merely because you caught up.
- **Clearly merged, superseded or obsolete:** cite the evidence and settle the thread using the harness's thread organizer when available. Preserve user changes and report any cleanup blockers. Do not close shared issues, post messages, delete worktrees or discard work without authorization.
- **Cannot verify:** state the missing access or evidence and leave the thread active; do not infer obsolescence.
